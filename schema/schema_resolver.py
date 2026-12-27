from __future__ import annotations
from collections.abc import Mapping
from urllib.parse import unquote
from copy import deepcopy
from pathlib import Path
from typing import Any
import json


class SchemaResolutionError(ValueError):
    """Raised when an OpenAPI schema reference cannot be resolved."""


class SchemaResolver:
    """Resolve OpenAPI schema references and compositions into nested mappings.

    The resolver keeps the source schema's keys and metadata, recursively
    resolves schema-valued keywords, and expands internal JSON Pointer refs.
    Circular refs are represented as ``{"$ref": ..., "x-circular": True}``
    leaves so recursive schemas remain finite and can be modeled by callers.
    """

    _SCHEMA_MAP_KEYS = ("properties", "patternProperties", "dependentSchemas")
    _SCHEMA_LIST_KEYS = ("allOf", "anyOf", "oneOf", "prefixItems")

    def __init__(self, spec: Mapping[str, Any]):
        if not isinstance(spec, Mapping):
            raise TypeError("OpenAPI specification must be a mapping")
        self.spec = spec

    def resolve_component(self, name: str) -> dict[str, Any]:
        """Resolve a named schema under ``components.schemas``."""
        ref = self._component_ref(name)
        target = self._resolve_pointer(ref)
        if not isinstance(target, Mapping):
            raise SchemaResolutionError(f"Schema component {name!r} is not an object")
        return self._resolve_schema(target, (ref,))

    def resolve_all_components(self) -> dict[str, dict[str, Any]]:
        """Resolve every named schema while retaining circular ref leaves."""
        schemas = self.spec.get("components", {}).get("schemas", {})
        if not isinstance(schemas, Mapping):
            raise SchemaResolutionError("components.schemas must be an object")
        return {name: self.resolve_component(name) for name in schemas}

    def resolve(self, schema: Mapping[str, Any]) -> dict[str, Any]:
        """Resolve refs and schema-valued keywords in an inline schema."""
        if not isinstance(schema, Mapping):
            raise TypeError("Schema must be a mapping")
        return self._resolve_schema(schema, ())

    def resolve_ref(self, ref: str) -> dict[str, Any]:
        """Resolve an internal JSON Pointer ref to a schema mapping."""
        target = self._resolve_pointer(ref)
        if not isinstance(target, Mapping):
            raise SchemaResolutionError(f"Reference {ref!r} does not point to a schema object")
        return self._resolve_schema(target, (ref,))

    def _resolve_schema(
        self, schema: Mapping[str, Any], ref_stack: tuple[str, ...]
    ) -> dict[str, Any]:
        ref = schema.get("$ref")
        if ref is not None:
            if not isinstance(ref, str):
                raise SchemaResolutionError(f"Schema $ref must be a string, got {ref!r}")
            if ref in ref_stack:
                return {"$ref": ref, "x-circular": True}

            target = self._resolve_pointer(ref)
            if not isinstance(target, Mapping):
                raise SchemaResolutionError(f"Reference {ref!r} does not point to a schema object")
            resolved = self._resolve_schema(target, ref_stack + (ref,))

            # OpenAPI 3.0 Reference Objects ignore siblings. Keeping useful
            # annotations and schema constraints here is practical for specs
            # that use the OpenAPI 3.1 behavior as well.
            siblings = {key: value for key, value in schema.items() if key != "$ref"}
            if siblings:
                resolved = self._merge_siblings(resolved, siblings, ref_stack + (ref,))
            return resolved

        result = deepcopy(dict(schema))
        for keyword in self._SCHEMA_MAP_KEYS:
            value = schema.get(keyword)
            if isinstance(value, Mapping):
                result[keyword] = {
                    key: self._resolve_schema(child, ref_stack)
                    if isinstance(child, Mapping)
                    else deepcopy(child)
                    for key, child in value.items()
                }

        for keyword in self._SCHEMA_LIST_KEYS:
            value = schema.get(keyword)
            if isinstance(value, list):
                result[keyword] = [
                    self._resolve_schema(child, ref_stack)
                    if isinstance(child, Mapping)
                    else deepcopy(child)
                    for child in value
                ]

        for keyword in ("items", "additionalProperties", "not", "if", "then", "else", "contains"):
            value = schema.get(keyword)
            if isinstance(value, Mapping):
                result[keyword] = self._resolve_schema(value, ref_stack)

        return result

    def _merge_siblings(
        self,
        resolved: dict[str, Any],
        siblings: Mapping[str, Any],
        ref_stack: tuple[str, ...],
    ) -> dict[str, Any]:
        merged = deepcopy(resolved)
        for key, value in siblings.items():
            if key in self._SCHEMA_MAP_KEYS and isinstance(value, Mapping):
                existing = merged.get(key, {})
                if not isinstance(existing, Mapping):
                    existing = {}
                props = dict(existing)
                props.update({
                    name: self._resolve_schema(child, ref_stack)
                    if isinstance(child, Mapping)
                    else deepcopy(child)
                    for name, child in value.items()
                })
                merged[key] = props
            elif key in self._SCHEMA_LIST_KEYS and isinstance(value, list):
                merged[key] = list(merged.get(key, [])) + [
                    self._resolve_schema(child, ref_stack)
                    if isinstance(child, Mapping)
                    else deepcopy(child)
                    for child in value
                ]
            elif key in ("items", "additionalProperties", "not", "if", "then", "else", "contains") and isinstance(value, Mapping):
                merged[key] = self._resolve_schema(value, ref_stack)
            else:
                merged[key] = deepcopy(value)
        return merged

    def _resolve_pointer(self, ref: str) -> Any:
        if not isinstance(ref, str) or not ref.startswith("#/"):
            raise SchemaResolutionError(f"Only internal JSON Pointer refs are supported: {ref!r}")

        result: Any = self.spec
        pointer = unquote(ref[2:])
        for raw_part in pointer.split("/"):
            part = raw_part.replace("~1", "/").replace("~0", "~")
            try:
                if isinstance(result, Mapping):
                    result = result[part]
                elif isinstance(result, list):
                    result = result[int(part)]
                else:
                    raise KeyError(part)
            except (KeyError, IndexError, ValueError, TypeError) as exc:
                raise SchemaResolutionError(f"Unresolvable JSON Pointer {ref!r} at {part!r}") from exc
        return result

    @staticmethod
    def _component_ref(name: str) -> str:
        escaped = name.replace("~", "~0").replace("/", "~1")
        return f"#/components/schemas/{escaped}"


class Results:
    @staticmethod
    def write_schema_to_json(schema: dict, filename: str) -> None:
        with open(filename, "w", encoding="utf-8") as f:
            json.dump(schema, f, indent=2)

    def walk(self, value):
        if isinstance(value, dict):
            yield value
            for child in value.values():
                yield from self.walk(child)
        elif isinstance(value, list):
            for child in value:
                yield from self.walk(child)

    def print_summary(self):
        for filename in (
        "logs/resolved_game_schema.json",
        "logs/resolved_all_schemas.json",
        ):
            path = Path(filename)
            data = json.loads(path.read_text(encoding="utf-8"))
            nodes = list(self.walk(data))
            refs = [node for node in nodes if "$ref" in node]
            circular = [node for node in refs if node.get("x-circular") is True]

            print(filename)
            print("  root type:", type(data).__name__)
            print("  top-level entries:", len(data) if isinstance(data, dict) else "n/a")
            print("  ref markers:", len(refs))
            print("  circular refs:", len(circular))
            print("  other refs:", len(refs) - len(circular))
            print("  allOf nodes:", sum("allOf" in node for node in nodes))
            print("  anyOf nodes:", sum("anyOf" in node for node in nodes))



if __name__ == "__main__":
    with open("schema/cfbd-openapi.json", encoding="utf-8") as f:
        spec = json.load(f)
    resolver = SchemaResolver(spec)
    game_schema = resolver.resolve_component("Game")
    all_schemas = {name: resolver.resolve_component(name) for name in spec.get("components", {}).get("schemas", {})}
    res = Results()
    res.write_schema_to_json(game_schema, "logs/resolved_game_schema.json")
    res.write_schema_to_json(all_schemas, "logs/resolved_all_schemas.json")
    print("Resolved Game schema written to logs/resolved_game_schema.json")
    print("Resolved all schemas written to logs/resolved_all_schemas.json\n")
    res.print_summary()
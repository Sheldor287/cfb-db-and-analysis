from __future__ import annotations

import json
import unittest
from pathlib import Path
from typing import Any

from write.schema_resolver import SchemaResolutionError, SchemaResolver


def walk(value: Any):
    """Yield every mapping nested in a schema tree."""
    if isinstance(value, dict):
        yield value
        for child in value.values():
            yield from walk(child)
    elif isinstance(value, list):
        for child in value:
            yield from walk(child)


class SchemaResolverUnitTests(unittest.TestCase):
    def test_resolves_refs_in_nested_properties_and_array_items(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "Leaf": {
                        "type": "object",
                        "properties": {"score": {"type": "integer", "format": "int32"}},
                    },
                    "Root": {
                        "type": "object",
                        "properties": {
                            "child": {"$ref": "#/components/schemas/Leaf"},
                            "children": {
                                "type": "array",
                                "items": {"$ref": "#/components/schemas/Leaf"},
                            },
                        },
                    },
                }
            },
        }

        resolved = SchemaResolver(spec).resolve_component("Root")

        self.assertEqual(
            resolved["properties"]["child"]["properties"]["score"]["type"],
            "integer",
        )
        self.assertEqual(
            resolved["properties"]["children"]["items"]["properties"]["score"]["format"],
            "int32",
        )
        self.assertFalse([node for node in walk(resolved) if "$ref" in node])

    def test_resolves_refs_inside_allof_and_anyof_without_dropping_composition(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "Base": {
                        "type": "object",
                        "properties": {"base": {"type": "string"}},
                    },
                    "Combined": {
                        "allOf": [
                            {"$ref": "#/components/schemas/Base"},
                            {
                                "type": "object",
                                "properties": {"extra": {"type": "integer"}},
                            },
                        ],
                        "properties": {
                            "choice": {
                                "anyOf": [
                                    {"$ref": "#/components/schemas/Base"},
                                    {"type": "string"},
                                ]
                            }
                        },
                    },
                }
            },
        }

        resolved = SchemaResolver(spec).resolve_component("Combined")

        self.assertEqual(len(resolved["allOf"]), 2)
        self.assertIn("base", resolved["allOf"][0]["properties"])
        self.assertEqual(len(resolved["properties"]["choice"]["anyOf"]), 2)
        self.assertEqual(
            resolved["properties"]["choice"]["anyOf"][0]["properties"]["base"]["type"],
            "string",
        )
        self.assertFalse([node for node in walk(resolved) if "$ref" in node])

    def test_marks_circular_refs_and_returns_a_finite_tree(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "Node": {
                        "type": "object",
                        "properties": {"next": {"$ref": "#/components/schemas/Node"}},
                    }
                }
            },
        }

        resolved = SchemaResolver(spec).resolve_component("Node")

        self.assertEqual(
            resolved["properties"]["next"],
            {"$ref": "#/components/schemas/Node", "x-circular": True},
        )

    def test_resolves_json_pointer_escaped_component_names(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "A/B~C": {"type": "string"},
                    "Root": {"$ref": "#/components/schemas/A~1B~0C"},
                }
            },
        }

        resolved = SchemaResolver(spec).resolve_component("Root")

        self.assertEqual(resolved["type"], "string")

    def test_rejects_external_and_missing_refs(self):
        resolver = SchemaResolver({"components": {"schemas": {}}})

        with self.assertRaises(SchemaResolutionError):
            resolver.resolve({"$ref": "https://example.com/schema.json"})
        with self.assertRaises(SchemaResolutionError):
            resolver.resolve({"$ref": "#/components/schemas/Missing"})


class CFBDOpenAPISpecTests(unittest.TestCase):
    def test_all_components_resolve_without_unresolved_refs(self):
        root = Path(__file__).resolve().parents[1]
        spec_path = root / "schema" / "cfbd-openapi.json"
        with spec_path.open(encoding="utf-8") as source:
            spec = json.load(source)

        source_schemas = spec.get("components", {}).get("schemas", {})
        resolved_schemas = SchemaResolver(spec).resolve_all_components()

        self.assertEqual(set(resolved_schemas), set(source_schemas))
        unresolved = [
            node
            for node in walk(resolved_schemas)
            if "$ref" in node and node.get("x-circular") is not True
        ]
        self.assertEqual(unresolved, [])


if __name__ == "__main__":
    unittest.main()

from __future__ import annotations

import re
from dataclasses import asdict, dataclass, field
from typing import Any


@dataclass(frozen=True)
class LogicalConstraint:
    kind: str
    value: Any = True


@dataclass(frozen=True)
class KeyCandidate:
    fields: tuple[str, ...]
    evidence: str
    confidence: str
    primary: bool = False
    scope_entity: str | None = None


@dataclass
class Attribute:
    name: str
    source_name: str
    kind: str
    openapi_type: str | None
    format: str | None
    required: bool
    nullable: bool
    enum: tuple[Any, ...] = ()
    default: Any = None
    has_default: bool = False
    constraints: list[LogicalConstraint] = field(default_factory=list)
    child_entity: str | None = None
    source_schema: dict[str, Any] = field(default_factory=dict)


@dataclass
class Entity:
    name: str
    source_schema: str
    attributes: list[Attribute] = field(default_factory=list)
    primary_key: tuple[str, ...] | None = None
    key_candidates: list[KeyCandidate] = field(default_factory=list)
    parent_entity: str | None = None
    is_component: bool = True


@dataclass(frozen=True)
class Relationship:
    source_entity: str
    source_attribute: str
    target_entity: str | None
    cardinality: str
    confidence: str
    evidence: str
    on_delete: str | None = None
    on_update: str | None = None


@dataclass(frozen=True)
class ModelIssue:
    code: str
    path: str
    message: str
    severity: str = "review"


@dataclass
class RelationalModel:
    entities: dict[str, Entity]
    relationships: list[Relationship]
    issues: list[ModelIssue]
    dependency_order: list[str]

    def to_dict(self) -> dict[str, Any]:
        """Return a JSON-compatible dataclass representation for review/export."""
        return asdict(self)


class RelationalModelBuilder:
    """Build a database-independent logical model from resolved OpenAPI schemas.

    Inferred key and foreign-key relationships are candidates only. The builder
    promotes a primary key only when the source schema explicitly marks it with
    ``x-primary-key``; it never invents key facts from an ``id``-shaped name.
    """

    _CHECK_KEYWORDS = (
        "minimum",
        "maximum",
        "exclusiveMinimum",
        "exclusiveMaximum",
        "multipleOf",
        "minLength",
        "maxLength",
        "pattern",
        "minItems",
        "maxItems",
        "uniqueItems",
    )
    _FOREIGN_KEY_ALIASES = {
        "home": "team",
        "away": "team",
        "hometeam": "team",
        "awayteam": "team",
        "offense": "team",
        "defense": "team",
        "puntingteam": "team",
        "receivingteam": "team",
        "winnerteam": "team",
        "college": "team",
        "provider": "provider",
        "nflteam": "nflteam",
        "wikidata": "wikidataentity",
        "nflathlete": "player",
        "fromconference": "conference",
        "toconference": "conference",
        "athlete": "player",
        "player": "player",
        "passer": "player",
        "rusher": "player",
        "punter": "player",
        "receiver": "player",
        "returner": "player",
        "blocker": "player",
        "target": "player",
    }

    def __init__(self) -> None:
        self.entities: dict[str, Entity] = {}
        self.relationships: list[Relationship] = []
        self.issues: list[ModelIssue] = []
        self._used_entity_names: set[str] = set()
        self._component_entity_names: dict[str, str] = {}
        self._component_schema_names: set[str] = set()

    def build(self, schemas: dict[str, Any]) -> RelationalModel:
        """Build entities, attributes, candidate keys, constraints and links."""
        self.entities = {}
        self.relationships = []
        self.issues = []
        self._used_entity_names = set()
        self._component_entity_names = {}
        self._component_schema_names = set(schemas)

        component_work: list[tuple[str, dict[str, Any], str]] = []
        for source_name, schema in schemas.items():
            if not isinstance(schema, dict):
                self.issues.append(ModelIssue("invalid_schema", source_name, "Schema is not an object"))
                continue
            combined = self._combine_all_of(schema, source_name)
            if not self._is_object_schema(combined):
                if "anyOf" in schema or "oneOf" in schema:
                    self.issues.append(
                        ModelIssue(
                            "top_level_union",
                            source_name,
                            "Top-level union is preserved for review and is not modeled as an entity.",
                        )
                    )
                continue
            normalized_name = self._snake_case(source_name)
            entity_name = self._allocate_name(source_name, self._used_entity_names)
            if entity_name != normalized_name:
                self.issues.append(
                    ModelIssue(
                        "entity_name_collision",
                        source_name,
                        f"Normalized entity name collided; assigned {entity_name!r}.",
                    )
                )
            self._component_entity_names[source_name] = entity_name
            component_work.append((source_name, combined, entity_name))

        # Reserve every component entity name before creating inline children;
        # this keeps nested names from stealing a later component's name.
        for source_name, schema, entity_name in component_work:
            self._build_entity(
                source_name,
                schema,
                source_name,
                None,
                True,
                entity_name_override=entity_name,
            )

        self._add_domain_lookup_entities(schemas)
        self._discover_id_relationships()
        self._discover_player_identity_links()
        self._discover_collection_relationships()
        order = self._dependency_order()
        return RelationalModel(self.entities, self.relationships, self.issues, order)

    def _build_entity(
        self,
        suggested_name: str,
        schema: dict[str, Any],
        source_path: str,
        parent_entity: str | None,
        is_component: bool,
        entity_name_override: str | None = None,
    ) -> str:
        if entity_name_override is None:
            normalized_name = self._snake_case(suggested_name)
            entity_name = self._allocate_name(suggested_name, self._used_entity_names)
            if entity_name != normalized_name:
                self.issues.append(
                    ModelIssue(
                        "entity_name_collision",
                        source_path,
                        f"Normalized entity name collided; assigned {entity_name!r}.",
                    )
                )
        else:
            entity_name = entity_name_override
        entity = Entity(
            name=entity_name,
            source_schema=source_path,
            parent_entity=parent_entity,
            is_component=is_component,
        )
        self.entities[entity_name] = entity

        properties = schema.get("properties", {})
        if not isinstance(properties, dict):
            self.issues.append(ModelIssue("invalid_properties", source_path, "properties must be an object"))
            return entity_name

        required_names = set(schema.get("required", []))
        field_names: set[str] = set()
        source_to_model_name: dict[str, str] = {}
        for source_field, field_schema in properties.items():
            field_path = f"{source_path}.{source_field}"
            model_field = self._allocate_name(source_field, field_names)
            source_to_model_name[source_field] = model_field
            if model_field != self._snake_case(source_field):
                self.issues.append(
                    ModelIssue(
                        "field_name_collision",
                        field_path,
                        f"Normalized field name collided; assigned {model_field!r}.",
                    )
                )
            if not isinstance(field_schema, dict):
                self.issues.append(ModelIssue("invalid_property", field_path, "Property schema is not an object"))
                continue

            field_schema = self._combine_all_of(field_schema, field_path)
            field_schema = self._normalize_simple_anyof(field_schema)
            required = source_field in required_names or field_schema.get("x-primary-key") is True
            nullable = bool(field_schema.get("nullable", False)) or not required
            if field_schema.get("x-primary-key") is True and field_schema.get("nullable") is True:
                self.issues.append(
                    ModelIssue(
                        "nullable_primary_key",
                        field_path,
                        "Property is marked both x-primary-key and nullable.",
                    )
                )
            kind, child_name = self._classify_property(
                entity_name, source_field, field_schema, field_path
            )
            attribute = Attribute(
                name=model_field,
                source_name=source_field,
                kind=kind,
                openapi_type=field_schema.get("type") if isinstance(field_schema.get("type"), str) else None,
                format=field_schema.get("format"),
                required=required,
                nullable=nullable,
                enum=tuple(field_schema.get("enum", ())) if isinstance(field_schema.get("enum"), list) else (),
                default=field_schema.get("default"),
                has_default="default" in field_schema,
                constraints=self._constraints(field_schema, required, nullable),
                child_entity=child_name,
                source_schema=dict(field_schema),
            )
            entity.attributes.append(attribute)

            if child_name is not None:
                cardinality = "one-to-many" if field_schema.get("type") == "array" else "one-to-one"
                self.relationships.append(
                    Relationship(
                        source_entity=entity_name,
                        source_attribute=model_field,
                        target_entity=child_name,
                        cardinality=cardinality,
                        confidence="explicit",
                        evidence="Nested object shape in OpenAPI schema",
                    )
                )

        self._add_key_candidates(entity, schema, source_to_model_name, source_path)
        return entity_name

    @staticmethod
    def _normalize_simple_anyof(schema: dict[str, Any]) -> dict[str, Any]:
        """Collapse an anyOf of string enums into one equivalent string enum."""
        branches = schema.get("anyOf")
        if not isinstance(branches, list) or not branches:
            return schema
        if not all(
            isinstance(branch, dict)
            and branch.get("type") == "string"
            and isinstance(branch.get("enum"), list)
            for branch in branches
        ):
            return schema

        values: list[Any] = []
        for branch in branches:
            for value in branch["enum"]:
                if value not in values:
                    values.append(value)
        normalized = dict(schema)
        normalized.pop("anyOf", None)
        normalized["type"] = "string"
        normalized["enum"] = values
        return normalized

    def _classify_property(
        self,
        parent_name: str,
        source_field: str,
        schema: dict[str, Any],
        path: str,
    ) -> tuple[str, str | None]:
        if schema.get("x-circular") is True:
            self.issues.append(
                ModelIssue("circular_schema_ref", path, "Circular reference retained as a reference marker.")
            )
            return "recursive_reference", None

        if "anyOf" in schema or "oneOf" in schema:
            self.issues.append(
                ModelIssue("union_attribute", path, "Union alternatives are preserved and need modeling review.")
            )
            return "union", None

        if schema.get("type") == "array":
            items = schema.get("items")
            referenced_component = self._referenced_component(items)
            if referenced_component is not None:
                return "object_collection", referenced_component
            if isinstance(items, dict) and self._is_object_schema(items):
                child_name = self._build_entity(
                    f"{parent_name}_{source_field}",
                    self._combine_all_of(items, path + "[]"),
                    path + "[]",
                    parent_name,
                    False,
                )
                return "object_collection", child_name
            collection_schema = {
                "type": "object",
                "x-collection-value": True,
                "properties": {
                    "position": {"type": "integer", "format": "int32"},
                    "value": dict(items) if isinstance(items, dict) else {},
                },
                "required": ["position", "value"],
            }
            child_name = self._build_entity(
                f"{parent_name}_{source_field}",
                collection_schema,
                path + "[]",
                parent_name,
                False,
            )
            return "scalar_collection", child_name

        referenced_component = self._referenced_component(schema)
        if referenced_component is not None:
            return "object", referenced_component

        if self._is_object_schema(schema):
            child_name = self._build_entity(
                f"{parent_name}_{source_field}",
                self._combine_all_of(schema, path),
                path,
                parent_name,
                False,
            )
            return "object", child_name

        if schema.get("type") in {"string", "integer", "number", "boolean"}:
            return "scalar", None
        return "unsupported", None

    def _referenced_component(self, schema: Any) -> str | None:
        if not isinstance(schema, dict):
            return None
        ref = schema.get("x-source-ref")
        prefix = "#/components/schemas/"
        if not isinstance(ref, str) or not ref.startswith(prefix):
            return None
        encoded_name = ref[len(prefix):]
        name = encoded_name.replace("~1", "/").replace("~0", "~")
        target = self._component_entity_names.get(name)
        if target is not None:
            return target
        if name in self._component_schema_names:
            # Primitive, enum, and collection aliases are inlined by the
            # resolver and remain attributes rather than separate entities.
            return None
        self.issues.append(
            ModelIssue(
                "unmodeled_component_reference",
                ref,
                "Referenced component is not an object entity in the logical model.",
            )
        )
        return None

    def _discover_collection_relationships(self) -> None:
        """Record many-to-many candidates represented by arrays of ID values."""
        targets: dict[str, list[str]] = {}
        for entity in self.entities.values():
            if entity.is_component:
                targets.setdefault(self._canonical(entity.source_schema), []).append(entity.name)

        for entity in self.entities.values():
            if not entity.is_component:
                continue
            for attribute in entity.attributes:
                if attribute.kind != "scalar_collection" or not attribute.source_name.lower().endswith("ids"):
                    continue
                target_key = self._canonical(attribute.source_name[:-3])
                matches = sorted(set(targets.get(target_key, [])))
                if len(matches) == 1:
                    self.relationships.append(
                        Relationship(
                            source_entity=entity.name,
                            source_attribute=attribute.name,
                            target_entity=matches[0],
                            cardinality="many-to-many candidate",
                            confidence="heuristic",
                            evidence=(
                                "Scalar ID collection name matches a component; "
                                f"association entity is {attribute.child_entity!r}"
                            ),
                        )
                    )
                elif len(matches) > 1:
                    self.issues.append(
                        ModelIssue(
                            "ambiguous_collection_target",
                            f"{entity.source_schema}.{attribute.source_name}",
                            f"ID collection matches multiple schemas: {matches!r}",
                        )
                    )

    def _add_key_candidates(
        self,
        entity: Entity,
        schema: dict[str, Any],
        source_to_model_name: dict[str, str],
        path: str,
    ) -> None:
        if schema.get("x-collection-value") is True and entity.parent_entity is not None:
            entity.key_candidates.append(
                KeyCandidate(
                    ("position",),
                    "Position is unique within the owning collection",
                    "structural",
                    scope_entity=entity.parent_entity,
                )
            )

        explicit = schema.get("x-primary-key")
        if isinstance(explicit, str):
            explicit = [explicit]
        if isinstance(explicit, list) and explicit:
            missing = [name for name in explicit if name not in source_to_model_name]
            if missing:
                self.issues.append(
                    ModelIssue("invalid_primary_key", path, f"x-primary-key names missing properties: {missing!r}")
                )
            else:
                fields = tuple(source_to_model_name[name] for name in explicit)
                entity.primary_key = fields
                entity.key_candidates.append(
                    KeyCandidate(fields, "Explicit x-primary-key schema annotation", "explicit", True)
                )

        normalized_entity = self._canonical(entity.source_schema)
        for attribute in entity.attributes:
            field_schema = attribute.source_schema
            if field_schema.get("x-primary-key") is True:
                entity.primary_key = (attribute.name,)
                entity.key_candidates.append(
                    KeyCandidate((attribute.name,), "Explicit x-primary-key property annotation", "explicit", True)
                )
            elif field_schema.get("x-unique") is True:
                entity.key_candidates.append(
                    KeyCandidate((attribute.name,), "Explicit x-unique property annotation", "explicit")
                )
            elif self._canonical(attribute.source_name) in {"id", normalized_entity + "id"}:
                entity.key_candidates.append(
                    KeyCandidate((attribute.name,), "ID-shaped property name", "heuristic")
                )

    def _add_domain_lookup_entities(self, schemas: dict[str, Any]) -> None:
        """Add lookup entities explicitly requested from API domain evidence."""
        def add_lookup(name: str, source: str, fields: list[dict[str, Any]], key_field: str, evidence: str) -> str:
            entity_name = self._allocate_name(name, self._used_entity_names)
            entity = Entity(entity_name, f"derived:{source}", is_component=False)
            for field_spec in fields:
                field_name = field_spec["name"]
                field_type = field_spec["type"]
                field_format = field_spec.get("format")
                enum_values = tuple(field_spec.get("enum", ()))
                nullable = bool(field_spec.get("nullable", False))
                source_schema = {"type": field_type}
                if field_format:
                    source_schema["format"] = field_format
                if enum_values:
                    source_schema["enum"] = list(enum_values)
                if nullable:
                    source_schema["nullable"] = True
                constraints = [LogicalConstraint("enum", enum_values)] if enum_values else []
                entity.attributes.append(
                    Attribute(
                        name=field_name,
                        source_name=field_spec.get("source_name", field_name),
                        kind="scalar",
                        openapi_type=field_type,
                        format=field_format,
                        required=not nullable,
                        nullable=nullable,
                        enum=enum_values,
                        constraints=constraints,
                        source_schema=source_schema,
                    )
                )
            entity.key_candidates.append(KeyCandidate((key_field,), evidence, "api-derived"))
            self.entities[entity_name] = entity
            return entity_name

        selected = schemas.get("SelectedOdds", {})
        selected_properties = selected.get("properties", {}) if isinstance(selected, dict) else {}
        if "providerId" in selected_properties:
            provider_enum = selected_properties.get("provider", {}).get("enum", [])
            provider_id = selected_properties["providerId"]
            add_lookup(
                "provider",
                "SelectedOdds.providerId+provider",
                [
                    {
                        "name": "provider_id",
                        "source_name": "providerId",
                        "type": provider_id.get("type", "integer"),
                        "format": provider_id.get("format", "int32"),
                    },
                    {"name": "name", "source_name": "provider", "type": "string", "enum": provider_enum},
                ],
                "provider_id",
                "Provider ID field in SelectedOdds",
            )
            self.issues.append(
                ModelIssue(
                    "lookup_values_require_api_observation",
                    "SelectedOdds.providerId",
                    "Provider names are enumerated, but providerId-to-name pairs must come from API response data.",
                )
            )

        player_sources = {"PlayerSearchResult", "PlayerUsage", "RosterPlayer"}
        if player_sources.intersection(set(schemas)):
            add_lookup(
                "player",
                "PlayerSearchResult+PlayerUsage+RosterPlayer",
                [{"name": "id", "type": "string"}],
                "id",
                "String player IDs shared by the player API response schemas",
            )

        draft_pick = schemas.get("DraftPick", {})
        draft_properties = draft_pick.get("properties", {}) if isinstance(draft_pick, dict) else {}
        if "nflTeamId" in draft_properties:
            fields = [
                {"name": "nfl_team_id", "source_name": "nflTeamId", "type": "integer", "format": "int32"},
                {"name": "name", "source_name": "nflTeam", "type": "string"},
            ]
            draft_team = schemas.get("DraftTeam", {})
            team_properties = draft_team.get("properties", {}) if isinstance(draft_team, dict) else {}
            for source_name in ("location", "nickname", "displayName", "logo"):
                prop = team_properties.get(source_name)
                if isinstance(prop, dict):
                    fields.append(
                        {
                            "name": self._snake_case(source_name),
                            "source_name": source_name,
                            "type": prop.get("type", "string"),
                            "format": prop.get("format"),
                            "nullable": prop.get("nullable", False),
                        }
                    )
            add_lookup(
                "nfl_team",
                "DraftPick+DraftTeam",
                fields,
                "nfl_team_id",
                "DraftPick.nflTeamId; descriptive fields from DraftTeam",
            )
            self.issues.append(
                ModelIssue(
                    "lookup_crosswalk_requires_api_data",
                    "DraftTeam",
                    "DraftTeam has no ID field; populate NFL team IDs from DraftPick and crosswalk names to DraftTeam metadata.",
                )
            )

        coach_profile = schemas.get("CoachProfile", {})
        coach_properties = coach_profile.get("properties", {}) if isinstance(coach_profile, dict) else {}
        if "wikidataId" in coach_properties:
            add_lookup(
                "wikidata_entity",
                "CoachProfile.wikidataId",
                [{"name": "wikidata_id", "source_name": "wikidataId", "type": "string"}],
                "wikidata_id",
                "External Wikidata identifier carried by CoachProfile",
            )

    def _discover_player_identity_links(self) -> None:
        player = self.entities.get("player")
        if player is None:
            return
        existing = {(r.source_entity, r.source_attribute, r.target_entity) for r in self.relationships}
        for entity in self.entities.values():
            if not entity.is_component or "player" not in entity.source_schema.lower():
                continue
            for attribute in entity.attributes:
                if attribute.source_name != "id" or attribute.openapi_type != "string":
                    continue
                link = (entity.name, attribute.name, player.name)
                if link in existing:
                    continue
                self.relationships.append(
                    Relationship(
                        source_entity=entity.name,
                        source_attribute=attribute.name,
                        target_entity=player.name,
                        cardinality="one-to-one candidate",
                        confidence="user-directed",
                        evidence="String id in a player API response schema",
                    )
                )

    def _discover_id_relationships(self) -> None:
        component_names = [
            entity.name for entity in self.entities.values()
            if entity.is_component or entity.source_schema.startswith("derived:")
        ]
        canonical_targets: dict[str, list[str]] = {}
        for name in component_names:
            canonical = self._canonical(name)
            canonical_targets.setdefault(canonical, []).append(name)
            if canonical.endswith("s"):
                canonical_targets.setdefault(canonical[:-1], []).append(name)

        existing = {(r.source_entity, r.source_attribute) for r in self.relationships}
        for entity in self.entities.values():
            for attribute in entity.attributes:
                if (entity.name, attribute.name) in existing:
                    continue
                canonical_field = self._canonical(attribute.source_name)
                if canonical_field == "id" or not canonical_field.endswith("id"):
                    continue
                target_key = canonical_field[:-2]
                original_target_key = target_key
                alias_target = self._FOREIGN_KEY_ALIASES.get(target_key)
                if alias_target is not None:
                    target_key = alias_target
                targets = sorted(set(canonical_targets.get(target_key, [])))
                if len(targets) == 1:
                    if targets[0] == entity.name:
                        continue
                    evidence = "Property name ends in Id and matches a component name"
                    if alias_target is not None:
                        evidence = (
                            f"ID field token {original_target_key!r} matched alias "
                            f"to {target_key!r}"
                        )
                    if target_key == "player":
                        target_id = next(
                            (a for a in self.entities[targets[0]].attributes if a.name == "id"),
                            None,
                        )
                        if target_id is not None and attribute.openapi_type != target_id.openapi_type:
                            self.issues.append(
                                ModelIssue(
                                    "relationship_type_mismatch",
                                    f"{entity.source_schema}.{attribute.source_name}",
                                    f"Player reference type {attribute.openapi_type!r} differs from player ID type {target_id.openapi_type!r}.",
                                )
                            )
                    self.relationships.append(
                        Relationship(
                            source_entity=entity.name,
                            source_attribute=attribute.name,
                            target_entity=targets[0],
                            cardinality="many-to-one candidate",
                            confidence="heuristic",
                            evidence=evidence,
                        )
                    )
                elif len(targets) > 1:
                    self.issues.append(
                        ModelIssue(
                            "ambiguous_foreign_key_candidate",
                            f"{entity.source_schema}.{attribute.source_name}",
                            f"ID-shaped property matches multiple schemas: {targets!r}",
                        )
                    )
                else:
                    self.issues.append(
                        ModelIssue(
                            "unresolved_foreign_key_candidate",
                            f"{entity.source_schema}.{attribute.source_name}",
                            "ID-shaped property has no matching component schema; relationship is not asserted.",
                        )
                    )

    def _dependency_order(self) -> list[str]:
        """Order entities using only explicit relationships; report cycles."""
        names = set(self.entities)
        dependencies: dict[str, set[str]] = {name: set() for name in names}
        for relation in self.relationships:
            if relation.confidence == "explicit" and relation.target_entity in names:
                if relation.source_entity == relation.target_entity:
                    continue
                # Explicit links here come from nested object/collection shape;
                # child rows depend on the containing entity. Heuristic ID
                # candidates are intentionally excluded from creation order.
                dependencies[relation.target_entity].add(relation.source_entity)

        ordered: list[str] = []
        remaining = {name: set(deps) for name, deps in dependencies.items()}
        while remaining:
            ready = sorted(name for name, deps in remaining.items() if not deps)
            if not ready:
                cycle_names = sorted(remaining)
                self.issues.append(
                    ModelIssue(
                        "dependency_cycle",
                        "relationships",
                        f"Explicit relationship dependencies contain a cycle: {cycle_names!r}",
                    )
                )
                ordered.extend(cycle_names)
                break
            for name in ready:
                ordered.append(name)
                remaining.pop(name)
            for deps in remaining.values():
                deps.difference_update(ready)
        return ordered

    def _constraints(self, schema: dict[str, Any], required: bool, nullable: bool) -> list[LogicalConstraint]:
        constraints: list[LogicalConstraint] = []
        if required and not nullable:
            constraints.append(LogicalConstraint("not_null"))
        if isinstance(schema.get("enum"), list):
            constraints.append(LogicalConstraint("enum", tuple(schema["enum"])))
        if schema.get("x-unique") is True:
            constraints.append(LogicalConstraint("unique"))
        if "default" in schema:
            constraints.append(LogicalConstraint("default", schema["default"]))
        for keyword in self._CHECK_KEYWORDS:
            if keyword in schema:
                constraints.append(LogicalConstraint(keyword, schema[keyword]))
        return constraints

    def _combine_all_of(self, schema: dict[str, Any], path: str) -> dict[str, Any]:
        """Combine object properties and required sets from allOf branches."""
        result = {key: value for key, value in schema.items() if key != "allOf"}
        properties: dict[str, Any] = {}
        required: set[str] = set()
        branches = schema.get("allOf", [])
        for branch_index, branch in enumerate(branches if isinstance(branches, list) else []):
            if not isinstance(branch, dict):
                continue
            combined = self._combine_all_of(branch, f"{path}.allOf[{branch_index}]")
            for name, child in combined.get("properties", {}).items():
                if name in properties and properties[name] != child:
                    self.issues.append(
                        ModelIssue(
                            "allof_property_conflict",
                            f"{path}.{name}",
                            "allOf branches define this property differently; later branch retained as candidate.",
                        )
                    )
                properties[name] = child
            required.update(combined.get("required", []))
            for key, value in combined.items():
                if key not in {"properties", "required"} and key not in result:
                    result[key] = value

        local_properties = schema.get("properties", {})
        if isinstance(local_properties, dict):
            for name, child in local_properties.items():
                if name in properties and properties[name] != child:
                    self.issues.append(
                        ModelIssue(
                            "allof_property_conflict",
                            f"{path}.{name}",
                            "Local property conflicts with an allOf branch; local definition retained.",
                        )
                    )
                properties[name] = child
        required.update(schema.get("required", []))
        if properties or "properties" in schema:
            result["properties"] = properties
        if required:
            result["required"] = sorted(required)
        return result

    @staticmethod
    def _is_object_schema(schema: dict[str, Any]) -> bool:
        if schema.get("type") == "object" or isinstance(schema.get("properties"), dict):
            return True
        return any(
            isinstance(branch, dict) and RelationalModelBuilder._is_object_schema(branch)
            for branch in schema.get("allOf", [])
        )

    @staticmethod
    def _snake_case(value: str) -> str:
        value = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", value)
        value = re.sub(r"[^A-Za-z0-9]+", "_", value).strip("_").lower()
        return value or "unnamed"

    @classmethod
    def _canonical(cls, value: str) -> str:
        return re.sub(r"[^a-z0-9]", "", value.lower())

    @classmethod
    def _allocate_name(cls, value: str, used: set[str]) -> str:
        base = cls._snake_case(value)
        candidate = base
        suffix = 2
        while candidate in used:
            candidate = f"{base}_{suffix}"
            suffix += 1
        used.add(candidate)
        return candidate


if __name__ == "__main__":
    import json
    from pathlib import Path
    from collections import Counter
    from schema_resolver import SchemaResolver


    spec = json.loads(Path("schema/cfbd-openapi.json").read_text(encoding="utf-8"))
    schemas = SchemaResolver(spec).resolve_all_components()
    model = RelationalModelBuilder().build(schemas)
    Path("logs/relational_model.json").write_text(
        json.dumps(model.to_dict(), indent=2), encoding="utf-8"
    )

    print("entities:", len(model.entities))
    print("attributes:", sum(len(entity.attributes) for entity in model.entities.values()))
    print("relationships:", len(model.relationships))
    print("key candidates:", sum(len(entity.key_candidates) for entity in model.entities.values()))
    print("explicit primary keys:", sum(entity.primary_key is not None for entity in model.entities.values()))
    print("issues by code:", dict(Counter(issue.code for issue in model.issues)))
    print("dependency order entries:", len(model.dependency_order))




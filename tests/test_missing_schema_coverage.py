from __future__ import annotations

import json
import unittest
from collections.abc import Mapping
from pathlib import Path
from typing import Any

from write.api_parser import TypeMapper
from write.relational_model import RelationalModelBuilder
from write.schema_resolver import SchemaResolver


ROOT = Path(__file__).resolve().parents[1]
SPEC_PATH = ROOT / "schema" / "cfbd-openapi.json"


def walk(value: Any):
    """Yield every mapping nested in a JSON-compatible value."""
    if isinstance(value, Mapping):
        yield value
        for child in value.values():
            yield from walk(child)
    elif isinstance(value, list):
        for child in value:
            yield from walk(child)


def metadata_counts(schemas: Mapping[str, Any]) -> dict[str, int]:
    nodes = list(walk(schemas))
    return {
        "nullable": sum("nullable" in node for node in nodes),
        "enum": sum("enum" in node for node in nodes),
        "required_fields": sum(
            len(node.get("required", []))
            for node in nodes
            if isinstance(node.get("required", []), list)
        ),
    }


class MissingSchemaCoverageTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        with SPEC_PATH.open(encoding="utf-8") as source:
            cls.spec = json.load(source)

        cls.source_schemas = cls.spec.get("components", {}).get("schemas", {})
        cls.resolved_schemas = SchemaResolver(cls.spec).resolve_all_components()

    def test_every_source_component_has_a_resolved_schema(self):
        self.assertTrue(self.source_schemas, "The OpenAPI spec has no component schemas")
        self.assertEqual(set(self.resolved_schemas), set(self.source_schemas))
        self.assertEqual(len(self.resolved_schemas), len(self.source_schemas))

    def test_resolved_schemas_have_no_unresolved_refs(self):
        unresolved_refs = [
            node
            for node in walk(self.resolved_schemas)
            if "$ref" in node and node.get("x-circular") is not True
        ]
        self.assertEqual(unresolved_refs, [])

    def test_required_nullable_and_enum_metadata_are_preserved(self):
        source_counts = metadata_counts(self.source_schemas)
        resolved_counts = metadata_counts(self.resolved_schemas)

        for key, source_count in source_counts.items():
            with self.subTest(metadata=key):
                self.assertGreater(source_count, 0, f"Expected source {key} metadata")
                self.assertGreaterEqual(resolved_counts[key], source_count)

    def test_every_primitive_type_and_format_in_spec_is_mappable(self):
        primitive_types = {"integer", "number", "string", "boolean"}
        observed = set()
        failures = []

        for node in walk(self.source_schemas):
            if node.get("type") not in primitive_types:
                continue
            key = (node["type"], node.get("format"))
            observed.add(key)
            try:
                TypeMapper.map_type(node)
            except (TypeError, ValueError, KeyError) as exc:
                failures.append((key, str(exc)))

        self.assertTrue(observed, "No primitive schema types were found")
        self.assertEqual(failures, [])

    def test_resolved_schema_tree_is_json_serializable(self):
        # The resolver's output is intended to be persisted as JSON artifacts.
        json.dumps(self.resolved_schemas)

    def test_referenced_object_components_are_not_duplicated_as_child_entities(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "Child": {
                        "type": "object",
                        "properties": {"value": {"type": "string"}},
                    },
                    "Parent": {
                        "type": "object",
                        "properties": {
                            "child": {"$ref": "#/components/schemas/Child"},
                            "children": {
                                "type": "array",
                                "items": {"$ref": "#/components/schemas/Child"},
                            },
                        },
                    },
                }
            },
        }
        resolved = SchemaResolver(spec).resolve_all_components()
        model = RelationalModelBuilder().build(resolved)

        self.assertEqual(set(model.entities), {"child", "parent"})
        parent = model.entities["parent"]
        child_attribute = next(attribute for attribute in parent.attributes if attribute.source_name == "child")
        children_attribute = next(
            attribute for attribute in parent.attributes if attribute.source_name == "children"
        )
        self.assertEqual(child_attribute.child_entity, "child")
        self.assertEqual(children_attribute.child_entity, "child")

    def test_referenced_scalar_components_remain_attributes_not_model_issues(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "Status": {"type": "string", "enum": ["active", "inactive"]},
                    "Record": {
                        "type": "object",
                        "properties": {"status": {"$ref": "#/components/schemas/Status"}},
                    },
                }
            },
        }
        resolved = SchemaResolver(spec).resolve_all_components()
        model = RelationalModelBuilder().build(resolved)

        self.assertEqual(set(model.entities), {"record"})
        status = model.entities["record"].attributes[0]
        self.assertEqual(status.kind, "scalar")
        self.assertEqual(status.enum, ("active", "inactive"))
        self.assertNotIn(
            "unmodeled_component_reference",
            {issue.code for issue in model.issues},
        )

    def test_known_semantic_id_aliases_remain_heuristic_relationships(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "Team": {"type": "object", "properties": {"id": {"type": "integer"}}},
                    "Conference": {"type": "object", "properties": {"id": {"type": "integer"}}},
                    "RosterPlayer": {"type": "object", "properties": {"id": {"type": "integer"}}},
                    "Record": {
                        "type": "object",
                        "properties": {
                            "homeId": {"type": "integer"},
                            "awayTeamId": {"type": "integer"},
                            "athleteId": {"type": "integer"},
                            "fromConferenceId": {"type": "integer"},
                        },
                    },
                }
            },
        }
        resolved = SchemaResolver(spec).resolve_all_components()
        model = RelationalModelBuilder().build(resolved)
        relationships = {
            relation.source_attribute: relation.target_entity
            for relation in model.relationships
            if relation.source_entity == "record" and relation.confidence == "heuristic"
        }

        self.assertEqual(
            relationships,
            {
                "home_id": "team",
                "away_team_id": "team",
                "athlete_id": "player",
                "from_conference_id": "conference",
            },
        )


    def test_unwraps_scalar_allof_and_string_enum_anyof_attributes(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "SeasonType": {"type": "string", "enum": ["regular", "postseason"]},
                    "Record": {
                        "type": "object",
                        "properties": {
                            "seasonType": {
                                "anyOf": [
                                    {"$ref": "#/components/schemas/SeasonType"},
                                    {"type": "string", "enum": ["preseason"]},
                                ]
                            },
                            "classification": {
                                "allOf": [{"type": "string", "enum": ["fbs", "fcs"]}],
                                "nullable": True,
                            },
                            "statValue": {
                                "anyOf": [
                                    {"type": "string"},
                                    {"type": "number", "format": "double"},
                                ]
                            },
                        },
                    },
                }
            },
        }
        model = RelationalModelBuilder().build(SchemaResolver(spec).resolve_all_components())
        attributes = {attribute.source_name: attribute for attribute in model.entities["record"].attributes}

        self.assertEqual(attributes["seasonType"].kind, "scalar")
        self.assertEqual(attributes["seasonType"].enum, ("regular", "postseason", "preseason"))
        self.assertEqual(attributes["classification"].kind, "scalar")
        self.assertEqual(attributes["classification"].enum, ("fbs", "fcs"))
        self.assertEqual(attributes["statValue"].kind, "union")


    def test_scalar_arrays_become_collection_entities_and_id_arrays_get_m2m_candidates(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "Recruit": {"type": "object", "properties": {"id": {"type": "string"}}},
                    "RosterPlayer": {
                        "type": "object",
                        "properties": {
                            "alternateNames": {"type": "array", "items": {"type": "string"}},
                            "recruitIds": {"type": "array", "items": {"type": "string"}},
                        },
                    },
                }
            },
        }
        resolved = SchemaResolver(spec).resolve_all_components()
        model = RelationalModelBuilder().build(resolved)
        owner = model.entities["roster_player"]
        alternate_names = next(a for a in owner.attributes if a.source_name == "alternateNames")
        recruit_ids = next(a for a in owner.attributes if a.source_name == "recruitIds")

        self.assertEqual(alternate_names.kind, "scalar_collection")
        self.assertIsNotNone(alternate_names.child_entity)
        collection = model.entities[alternate_names.child_entity]
        self.assertEqual({a.name for a in collection.attributes}, {"position", "value"})
        self.assertTrue(
            any(key.scope_entity == owner.name for key in collection.key_candidates)
        )
        self.assertTrue(
            any(
                relation.source_entity == owner.name
                and relation.source_attribute == recruit_ids.name
                and relation.target_entity == "recruit"
                and relation.cardinality == "many-to-many candidate"
                for relation in model.relationships
            )
        )


    def test_api_derived_provider_player_nfl_team_and_wikidata_lookups(self):
        spec = {
            "openapi": "3.0.0",
            "components": {
                "schemas": {
                    "SelectedOdds": {
                        "type": "object",
                        "properties": {
                            "providerId": {"type": "integer", "format": "int32"},
                            "provider": {"type": "string", "enum": ["DraftKings", "Bovada"]},
                        },
                    },
                    "PlayerSearchResult": {"type": "object", "properties": {"id": {"type": "string"}}},
                    "PlayerUsage": {"type": "object", "properties": {"id": {"type": "string"}}},
                    "RosterPlayer": {"type": "object", "properties": {"id": {"type": "string"}}},
                    "DraftPick": {
                        "type": "object",
                        "properties": {
                            "nflAthleteId": {"type": "integer", "format": "int32"},
                            "nflTeamId": {"type": "integer", "format": "int32"},
                            "nflTeam": {"type": "string"},
                        },
                    },
                    "DraftTeam": {"type": "object", "properties": {"displayName": {"type": "string"}}},
                    "CoachProfile": {"type": "object", "properties": {"wikidataId": {"type": "string", "nullable": True}}},
                    "TeamStat": {
                        "type": "object",
                        "properties": {
                            "statValue": {"anyOf": [{"type": "string"}, {"type": "number", "format": "double"}]}
                        },
                    },
                }
            },
        }
        model = RelationalModelBuilder().build(SchemaResolver(spec).resolve_all_components())
        links = {(r.source_entity, r.source_attribute, r.target_entity) for r in model.relationships}

        self.assertTrue({"provider", "player", "nfl_team", "wikidata_entity"}.issubset(model.entities))
        self.assertIn(("selected_odds", "provider_id", "provider"), links)
        self.assertIn(("draft_pick", "nfl_team_id", "nfl_team"), links)
        self.assertIn(("draft_pick", "nfl_athlete_id", "player"), links)
        self.assertIn(("coach_profile", "wikidata_id", "wikidata_entity"), links)
        self.assertIn(("player_search_result", "id", "player"), links)
        self.assertFalse(any(source == target for source, _, target in links))
        self.assertIn("relationship_type_mismatch", {issue.code for issue in model.issues})
        team_stat = model.entities["team_stat"]
        stat_value = next(a for a in team_stat.attributes if a.source_name == "statValue")
        self.assertEqual(stat_value.kind, "union")
        self.assertFalse(any(r.source_entity == "team_stat" and r.source_attribute == stat_value.name for r in model.relationships))


if __name__ == "__main__":
    unittest.main()



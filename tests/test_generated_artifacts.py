from __future__ import annotations

import unittest
from pathlib import Path

from sqlalchemy.dialects import postgresql
from sqlalchemy.inspection import inspect
from sqlalchemy.orm import configure_mappers
from sqlalchemy.schema import CreateIndex, CreateTable

from sql.alchemy_schema.models import Base
from write.sqlalchemy_generator import SQLAlchemyModelGenerator


DDL_PATH = "sql/ddl_schema/all.sql"


class GeneratedArtifactConsistencyTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tables = SQLAlchemyModelGenerator()._parse(
            Path(DDL_PATH).read_text(encoding="utf-8")
        )
        cls.metadata = Base.metadata
        configure_mappers()

    def test_every_ddl_table_and_column_has_an_orm_mapping(self):
        self.assertEqual(
            set(self.metadata.tables),
            {f"{schema}.{name}" for schema, name in self.tables},
        )
        for key, ddl_table in self.tables.items():
            metadata_table = self.metadata.tables[f"{key[0]}.{key[1]}"]
            with self.subTest(table=key):
                self.assertEqual(
                    set(metadata_table.columns.keys()),
                    {column.name for column in ddl_table.columns},
                )
                for ddl_column in ddl_table.columns:
                    orm_column = metadata_table.c[ddl_column.name]
                    self.assertEqual(orm_column.nullable, ddl_column.nullable, ddl_column.name)
                    self.assertEqual(
                        self._normalized_type(ddl_column.sql_type),
                        self._normalized_type(
                            orm_column.type.compile(dialect=postgresql.dialect())
                        ),
                        ddl_column.name,
                    )

    def test_primary_unique_check_and_foreign_key_constraints_match(self):
        expected_fk_count = 0
        expected_check_count = 0
        expected_unique_count = 0
        for key, ddl_table in self.tables.items():
            table = self.metadata.tables[f"{key[0]}.{key[1]}"]
            expected_pk = next(
                (cols for kind, _, cols, _ in ddl_table.constraints if kind == "primary_key"),
                tuple(column.name for column in ddl_table.columns if column.inline_primary_key),
            )
            with self.subTest(table=key, constraint="primary key"):
                self.assertEqual(tuple(table.primary_key.columns.keys()), tuple(expected_pk))

            expected_uniques = {
                (name, tuple(columns))
                for kind, name, columns, _ in ddl_table.constraints
                if kind == "unique"
            }
            actual_uniques = {
                (constraint.name, tuple(column.name for column in constraint.columns))
                for constraint in table.constraints
                if constraint.__class__.__name__ == "UniqueConstraint"
            }
            expected_unique_count += len(expected_uniques)
            with self.subTest(table=key, constraint="unique"):
                self.assertEqual(actual_uniques, expected_uniques)

            expected_checks = {
                name for kind, name, _, _ in ddl_table.constraints if kind == "check"
            }
            actual_checks = {
                constraint.name for constraint in table.constraints
                if constraint.__class__.__name__ == "CheckConstraint"
            }
            expected_check_count += len(expected_checks)
            with self.subTest(table=key, constraint="check"):
                self.assertEqual(actual_checks, expected_checks)

            expected_fks = {
                (name, columns[0], target)
                for kind, name, columns, target in ddl_table.constraints
                if kind == "foreign_key"
            }
            actual_fks = {
                (
                    constraint.name,
                    next(iter(constraint.columns)).name,
                    next(iter(constraint.elements)).target_fullname,
                )
                for constraint in table.foreign_key_constraints
            }
            expected_fk_count += len(expected_fks)
            with self.subTest(table=key, constraint="foreign key"):
                self.assertEqual(actual_fks, expected_fks)

        self.assertGreater(expected_unique_count, 0)
        self.assertGreater(expected_check_count, 0)
        self.assertEqual(expected_fk_count, sum(len(t.foreign_key_constraints) for t in self.metadata.tables.values()))

    def test_indexes_and_orm_relationships_match_emitted_foreign_keys(self):
        expected_index_names = {
            name for table in self.tables.values() for name, _ in table.indexes
        }
        actual_index_names = {
            index.name for table in self.metadata.tables.values() for index in table.indexes
        }
        self.assertEqual(actual_index_names, expected_index_names)

        mapper_relationship_count = sum(
            len(inspect(mapper.class_).relationships)
            for mapper in Base.registry.mappers
        )
        self.assertEqual(
            mapper_relationship_count,
            sum(len(table.foreign_key_constraints) for table in self.metadata.tables.values()),
        )

    def test_every_table_and_index_compiles_for_postgresql(self):
        dialect = postgresql.dialect()
        for table in self.metadata.tables.values():
            with self.subTest(table=table.fullname):
                self.assertIn("CREATE TABLE", str(CreateTable(table).compile(dialect=dialect)))
                for index in table.indexes:
                    self.assertIn("CREATE INDEX", str(CreateIndex(index).compile(dialect=dialect)))

    def test_lookup_foreign_keys_and_known_review_cases_are_preserved(self):
        self.assertIn("cfbd.provider", self.metadata.tables)
        self.assertIn("cfbd.player", self.metadata.tables)
        self.assertIn("cfbd.nfl_team", self.metadata.tables)
        self.assertIn("cfbd.wikidata_entity", self.metadata.tables)

        selected_odds = self.metadata.tables["cfbd.selected_odds"]
        self.assertTrue(any(
            fk.elements[0].target_fullname == "cfbd.provider.provider_id"
            for fk in selected_odds.foreign_key_constraints
        ))
        draft_pick = self.metadata.tables["cfbd.draft_pick"]
        self.assertTrue(any(
            fk.elements[0].target_fullname == "cfbd.nfl_team.nfl_team_id"
            for fk in draft_pick.foreign_key_constraints
        ))
        self.assertFalse(any(
            fk.columns.keys() == ["nfl_athlete_id"]
            for fk in draft_pick.foreign_key_constraints
        ))

        team_stat = self.metadata.tables["cfbd.team_stat"]
        self.assertEqual(
            self._normalized_type(team_stat.c.stat_value.type.compile(dialect=postgresql.dialect())),
            "JSONB",
        )
        self.assertFalse(any(
            fk.columns.keys() == ["stat_value"]
            for fk in team_stat.foreign_key_constraints
        ))

    @staticmethod
    def _normalized_type(sql_type: str) -> str:
        value = " ".join(sql_type.upper().split())
        return {
            "TIMESTAMPTZ": "TIMESTAMP WITH TIME ZONE",
            "TIME": "TIME WITHOUT TIME ZONE",
        }.get(value, value)


if __name__ == "__main__":
    unittest.main()

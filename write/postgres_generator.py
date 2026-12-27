from __future__ import annotations

import argparse
import hashlib
import json
import re
from pathlib import Path
from typing import Any

from write.relational_model import Attribute, Entity, RelationalModel


class DDLGenerationError(ValueError):
    """Raised when the logical model cannot be rendered safely as PostgreSQL."""


class PostgresDDLGenerator:
    """Render a logical relational model as organized PostgreSQL DDL files.

    Only explicit primary/unique keys are enforced, along with the API-derived
    keys on the synthetic lookup entities. Candidate relationships become FKs
    only when the target is one of those known unique keys and the SQL types
    match. Remaining candidates are documented in ``95_review.sql``.
    """

    def __init__(self, schema_name: str = "cfbd") -> None:
        self.schema_name = self._validate_identifier(schema_name)
        self._review: list[str] = []

    def generate(self, model: RelationalModel, output_dir: str | Path) -> list[Path]:
        output = Path(output_dir)
        table_dir = output / "tables"
        table_dir.mkdir(parents=True, exist_ok=True)
        self._review = []

        paths: list[Path] = []
        schema_file = output / "00_create_schema.sql"
        schema_file.write_text(
            f"CREATE SCHEMA IF NOT EXISTS {self._q(self.schema_name)};\n",
            encoding="utf-8",
        )
        paths.append(schema_file)

        key_map = self._key_map(model)
        table_files: list[Path] = []
        for index, entity_name in enumerate(sorted(model.entities), start=1):
            entity = model.entities[entity_name]
            content = self._render_table(entity, key_map.get(entity_name), model, key_map)
            table_file = table_dir / f"{index:04d}_{entity_name}.sql"
            table_file.write_text(content, encoding="utf-8")
            table_files.append(table_file)
        associations = self._association_tables(model, key_map)
        for index, association in enumerate(associations, start=1):
            table_file = table_dir / f"a{index:04d}_{association['name']}.sql"
            table_file.write_text(self._render_association_table(association, model, key_map), encoding="utf-8")
            table_files.append(table_file)
        paths.extend(table_files)

        constraints = self._render_foreign_keys(model, key_map)
        constraint_file = output / "80_constraints.sql"
        constraint_file.write_text(constraints, encoding="utf-8")
        paths.append(constraint_file)

        indexes = self._render_indexes(model, key_map)
        index_file = output / "90_indexes.sql"
        index_file.write_text(indexes, encoding="utf-8")
        paths.append(index_file)

        self._review.extend(
            f"Model issue [{issue.code}] {issue.path}: {issue.message}"
            for issue in model.issues
        )
        review_file = output / "95_review.sql"
        review_file.write_text(
            "-- Review items retained from the logical model and DDL generation.\n"
            + "".join(f"-- {line}\n" for line in self._review),
            encoding="utf-8",
        )
        paths.append(review_file)

        combined_file = output / "all.sql"
        combined = [schema_file.read_text(encoding="utf-8")]
        combined.extend(path.read_text(encoding="utf-8") for path in table_files)
        combined.extend((constraint_file.read_text(encoding="utf-8"), index_file.read_text(encoding="utf-8"), review_file.read_text(encoding="utf-8")))
        combined_file.write_text("\n".join(combined), encoding="utf-8")
        paths.append(combined_file)

        readme = output / "README.md"
        readme.write_text(self._readme(len(table_files)), encoding="utf-8")
        paths.append(readme)
        return paths

    def _render_table(
        self,
        entity: Entity,
        primary_key: tuple[str, ...] | None,
        model: RelationalModel,
        key_map: dict[str, tuple[str, ...]],
    ) -> str:
        columns: list[str] = []
        table_constraints: list[str] = []
        for attribute in entity.attributes:
            if attribute.kind in {"object", "object_collection", "scalar_collection"} and attribute.child_entity:
                if attribute.kind == "object":
                    target = model.entities[attribute.child_entity]
                    if target.parent_entity != entity.name:
                        ref_column = self._reference_column(attribute)
                        ref_type = self._key_type(target, key_map)
                        columns.append(f"  {self._q(ref_column)} {ref_type}" + ("" if attribute.nullable else " NOT NULL"))
                continue
            sql_type = self._sql_type(attribute)
            if sql_type is None:
                self._review.append(
                    f"Omitted unsupported attribute {entity.name}.{attribute.name} ({attribute.kind}, {attribute.openapi_type})."
                )
                continue
            column = f"  {self._q(attribute.name)} {sql_type}"
            if not attribute.nullable:
                column += " NOT NULL"
            if attribute.has_default:
                column += f" DEFAULT {self._literal(attribute.default, sql_type)}"
            columns.append(column)
            table_constraints.extend(self._check_constraints(entity.name, attribute))
            if any(constraint.kind == "unique" for constraint in attribute.constraints):
                table_constraints.append(
                    f"  CONSTRAINT {self._q(self._constraint_name('uq', entity.name, attribute.name))} UNIQUE ({self._q(attribute.name)})"
                )

        model_key = self._model_key(entity)
        if not model_key:
            columns.insert(0, '  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY')
        elif primary_key:
            missing = [field for field in primary_key if not any(a.name == field for a in entity.attributes)]
            if missing:
                raise DDLGenerationError(f"{entity.name} primary key fields are absent: {missing}")
            table_constraints.append(
                "  CONSTRAINT " + self._q(self._constraint_name("pk", entity.name, *primary_key))
                + " PRIMARY KEY (" + ", ".join(self._q(field) for field in primary_key) + ")"
            )
        if not columns and not table_constraints:
            columns.append("  _empty_row BOOLEAN")
            self._review.append(f"{entity.name} has no renderable columns; added a placeholder column.")

        if entity.parent_entity is not None:
            parent = model.entities[entity.parent_entity]
            columns.append(f"  {self._q(self._parent_column(entity))} {self._key_type(parent, key_map)} NOT NULL")
            if entity.source_schema.endswith("[]"):
                columns.append('  "collection_position" INTEGER NOT NULL')
                table_constraints.append(
                    "  CONSTRAINT " + self._q(self._constraint_name("uq", entity.name, "parent", "position"))
                    + f" UNIQUE ({self._q(self._parent_column(entity))}, {self._q('collection_position')})"
                )
        definitions = columns + table_constraints
        return (
            f"-- Source: {entity.source_schema}\n"
            f"CREATE TABLE {self._q(self.schema_name)}.{self._q(entity.name)} (\n"
            + ",\n".join(definitions)
            + "\n);\n"
        )

    def _association_tables(
        self, model: RelationalModel, key_map: dict[str, tuple[str, ...]]
    ) -> list[dict[str, str]]:
        associations: list[dict[str, str]] = []
        for entity in model.entities.values():
            for attribute in entity.attributes:
                if attribute.kind != "object_collection" or not attribute.child_entity:
                    continue
                target = model.entities[attribute.child_entity]
                if target.parent_entity == entity.name:
                    continue
                name = self._constraint_name("link", entity.name, attribute.name)
                associations.append({"name": name, "source": entity.name, "attribute": attribute.name, "target": target.name})
        return associations

    def _render_association_table(
        self, association: dict[str, str], model: RelationalModel, key_map: dict[str, tuple[str, ...]]
    ) -> str:
        source = model.entities[association["source"]]
        target = model.entities[association["target"]]
        attr = next(a for a in source.attributes if a.name == association["attribute"])
        return (
            f"-- Normalized array: {source.name}.{attr.source_name}\n"
            f"CREATE TABLE {self._q(self.schema_name)}.{self._q(association['name'])} (\n"
            f'  "parent_row_id" {self._key_type(source, key_map)} NOT NULL,\n'
            '  "collection_position" INTEGER NOT NULL,\n'
            f'  "target_row_id" {self._key_type(target, key_map)} NOT NULL,\n'
            f"  CONSTRAINT {self._q(self._constraint_name('pk', association['name'], 'parent', 'position'))} PRIMARY KEY (\"parent_row_id\", \"collection_position\")\n"
            ");\n"
        )

    def _render_foreign_keys(
        self,
        model: RelationalModel,
        key_map: dict[str, tuple[str, ...]],
    ) -> str:
        statements: list[str] = []
        seen: set[tuple[str, str, str, tuple[str, ...]]] = set()

        def add_fk(source_table: str, source_column: str, target_table: str, label: str) -> None:
            target = model.entities[target_table]
            target_key = key_map.get(target_table)
            if not target_key or len(target_key) != 1:
                self._review.append(f"Structural FK {label} omitted: target key is composite or missing.")
                return
            target_type = self._key_type(target, key_map)
            source_type = self._generated_column_type(source_table, source_column, model, key_map)
            if source_table not in model.entities:
                association = next(
                    (item for item in self._association_tables(model, key_map) if item["name"] == source_table),
                    None,
                )
                if association is not None:
                    owner = association["source"] if source_column == "parent_row_id" else association["target"]
                    source_type = self._key_type(model.entities[owner], key_map)
            if source_type != target_type:
                self._review.append(f"Structural FK {label} omitted: generated column types differ.")
                return
            name = self._constraint_name("fk", source_table, source_column, target_table)
            statements.append(
                f"ALTER TABLE {self._q(self.schema_name)}.{self._q(source_table)}\n"
                f"  ADD CONSTRAINT {self._q(name)} FOREIGN KEY ({self._q(source_column)})\n"
                f"  REFERENCES {self._q(self.schema_name)}.{self._q(target_table)} ({self._q(target_key[0])});"
            )

        for entity in model.entities.values():
            if entity.parent_entity is not None:
                add_fk(entity.name, self._parent_column(entity), entity.parent_entity, f"{entity.name} owner")
            for attribute in entity.attributes:
                if attribute.kind == "object" and attribute.child_entity:
                    target = model.entities[attribute.child_entity]
                    if target.parent_entity != entity.name:
                        add_fk(entity.name, self._reference_column(attribute), target.name, f"{entity.name}.{attribute.name}")
        for association in self._association_tables(model, key_map):
            add_fk(association["name"], "parent_row_id", association["source"], f"{association['name']} parent")
            add_fk(association["name"], "target_row_id", association["target"], f"{association['name']} target")

        for relation in model.relationships:
            if relation.confidence == "explicit":
                continue
            if not relation.target_entity or relation.source_entity not in model.entities or relation.target_entity not in model.entities:
                continue
            source = model.entities[relation.source_entity]
            target = model.entities[relation.target_entity]
            source_attr = next((attr for attr in source.attributes if attr.name == relation.source_attribute), None)
            target_key = key_map.get(target.name)
            if source_attr is None or source_attr.kind != "scalar":
                self._review.append(
                    f"No scalar FK column for {source.name}.{relation.source_attribute} -> {target.name} ({relation.evidence})."
                )
                continue
            if not target_key or target_key[0] == "cfbd_id":
                self._review.append(
                    f"FK candidate {source.name}.{source_attr.name} -> {target.name} omitted: target has no enforced unique key."
                )
                continue
            if len(target_key) != 1:
                self._review.append(
                    f"FK candidate {source.name}.{source_attr.name} -> {target.name} omitted: composite target key needs an explicit mapping."
                )
                continue
            target_attr = next((attr for attr in target.attributes if attr.name == target_key[0]), None)
            if target_attr is None or self._sql_type(source_attr) != self._sql_type(target_attr):
                self._review.append(
                    f"FK candidate {source.name}.{source_attr.name} -> {target.name}.{target_key[0]} omitted: SQL type mismatch or missing target column."
                )
                continue
            dedupe = (source.name, source_attr.name, target.name, target_key)
            if dedupe in seen:
                continue
            seen.add(dedupe)
            name = self._constraint_name("fk", source.name, source_attr.name, target.name)
            statement = (
                f"ALTER TABLE {self._q(self.schema_name)}.{self._q(source.name)}\n"
                f"  ADD CONSTRAINT {self._q(name)} FOREIGN KEY ({self._q(source_attr.name)})\n"
                f"  REFERENCES {self._q(self.schema_name)}.{self._q(target.name)} ({self._q(target_key[0])});"
            )
            if relation.on_delete:
                statement += f"\n  -- ON DELETE {relation.on_delete}"
            if relation.on_update:
                statement += f"\n  -- ON UPDATE {relation.on_update}"
            statements.append(statement)
        if not statements:
            statements.append("-- No enforceable foreign keys were present in the logical model.")
        return "-- Foreign keys to enforced unique keys only. PostgreSQL defaults to NO ACTION.\n" + "\n\n".join(statements) + "\n"

    def _render_indexes(self, model: RelationalModel, key_map: dict[str, tuple[str, ...]]) -> str:
        statements: list[str] = []
        seen: set[tuple[str, str]] = set()

        def add_index(table: str, column: str) -> None:
            key = (table, column)
            if key in seen:
                return
            seen.add(key)
            index_name = self._constraint_name("ix", table, column)
            statements.append(
                f"CREATE INDEX {self._q(index_name)} ON {self._q(self.schema_name)}.{self._q(table)} ({self._q(column)});"
            )

        for entity in model.entities.values():
            if entity.parent_entity is not None:
                add_index(entity.name, self._parent_column(entity))
            for attribute in entity.attributes:
                if attribute.kind == "object" and attribute.child_entity:
                    target = model.entities[attribute.child_entity]
                    if target.parent_entity != entity.name:
                        add_index(entity.name, self._reference_column(attribute))
        for association in self._association_tables(model, key_map):
            add_index(association["name"], "parent_row_id")
            add_index(association["name"], "target_row_id")

        for relation in model.relationships:
            if relation.confidence == "explicit":
                continue
            if not relation.target_entity or relation.source_entity not in model.entities:
                continue
            source = model.entities[relation.source_entity]
            attr = next((item for item in source.attributes if item.name == relation.source_attribute), None)
            target = model.entities.get(relation.target_entity)
            if attr is None or attr.kind != "scalar" or target is None or not key_map.get(target.name) or key_map[target.name][0] == "cfbd_id":
                continue
            if self._sql_type(attr) != self._sql_type(next((a for a in target.attributes if a.name == key_map[target.name][0]), attr)):
                continue
            add_index(source.name, attr.name)
        return "-- Indexes for emitted foreign keys.\n" + ("\n".join(statements) if statements else "-- No foreign-key indexes were generated.") + "\n"

    def _key_map(self, model: RelationalModel) -> dict[str, tuple[str, ...]]:
        keys: dict[str, tuple[str, ...]] = {}
        for entity in model.entities.values():
            if entity.primary_key:
                keys[entity.name] = entity.primary_key
                continue
            # These API-derived lookup keys were explicitly requested as identifiers.
            api_keys = [candidate for candidate in entity.key_candidates if candidate.confidence == "api-derived"]
            if len(api_keys) == 1 and len(api_keys[0].fields) == 1:
                keys[entity.name] = api_keys[0].fields
            else:
                keys[entity.name] = ("cfbd_id",)
        return keys

    @staticmethod
    def _model_key(entity: Entity) -> tuple[str, ...] | None:
        if entity.primary_key:
            return entity.primary_key
        api_keys = [candidate for candidate in entity.key_candidates if candidate.confidence == "api-derived"]
        return api_keys[0].fields if len(api_keys) == 1 else None

    def _key_type(self, entity: Entity, key_map: dict[str, tuple[str, ...]]) -> str:
        key = key_map[entity.name]
        if key == ("cfbd_id",):
            return "BIGINT"
        if len(key) != 1:
            raise DDLGenerationError(f"Composite key for {entity.name} needs explicit FK mapping")
        attr = next((item for item in entity.attributes if item.name == key[0]), None)
        if attr is None or self._sql_type(attr) is None:
            raise DDLGenerationError(f"Key column {entity.name}.{key[0]} has no supported SQL type")
        return self._sql_type(attr) or "BIGINT"

    @staticmethod
    def _parent_column(entity: Entity) -> str:
        names = {attribute.name for attribute in entity.attributes}
        name = "parent_row_id"
        suffix = 2
        while name in names:
            name = f"parent_row_id_{suffix}"
            suffix += 1
        return name

    @staticmethod
    def _reference_column(attribute: Attribute) -> str:
        return f"{attribute.name}_ref_id"

    def _generated_column_type(
        self, table_name: str, column_name: str, model: RelationalModel, key_map: dict[str, tuple[str, ...]]
    ) -> str | None:
        entity = model.entities.get(table_name)
        if entity is None:
            for relation in model.relationships:
                if relation.source_entity == table_name:
                    return self._key_type(model.entities[relation.source_entity], key_map)
            return None
        if column_name == self._parent_column(entity) and entity.parent_entity:
            return self._key_type(model.entities[entity.parent_entity], key_map)
        if column_name.endswith("_ref_id"):
            attr_name = column_name[:-7]
            attr = next((a for a in entity.attributes if a.name == attr_name), None)
            if attr and attr.child_entity:
                return self._key_type(model.entities[attr.child_entity], key_map)
        return None

    def _check_constraints(self, entity_name: str, attribute: Attribute) -> list[str]:
        checks: list[str] = []
        col = self._q(attribute.name)
        for constraint in attribute.constraints:
            kind, value = constraint.kind, constraint.value
            expression: str | None = None
            if kind == "enum":
                values = list(value)
                if values:
                    expression = f"{col} IN ({', '.join(self._literal(item) for item in values)})"
            elif kind in {"minimum", "maximum", "exclusiveMinimum", "exclusiveMaximum"}:
                operator = {"minimum": ">=", "maximum": "<=", "exclusiveMinimum": ">", "exclusiveMaximum": "<"}[kind]
                expression = f"{col} {operator} {self._literal(value)}"
            elif kind == "minLength":
                expression = f"char_length({col}) >= {int(value)}"
            elif kind == "maxLength":
                expression = f"char_length({col}) <= {int(value)}"
            elif kind == "pattern":
                expression = f"{col} ~ {self._literal(value)}"
            elif kind == "multipleOf":
                expression = f"MOD({col}::numeric, {self._literal(value)}) = 0"
            elif kind not in {"not_null", "unique", "default"}:
                self._review.append(f"Constraint {kind} on {entity_name}.{attribute.name} needs review and was not emitted.")
            if expression:
                name = self._constraint_name("ck", entity_name, attribute.name, kind)
                checks.append(f"  CONSTRAINT {self._q(name)} CHECK ({expression})")
        return checks

    def _sql_type(self, attribute: Attribute) -> str | None:
        if attribute.kind == "union":
            return "JSONB"
        if attribute.kind == "recursive_reference":
            return "JSONB"
        if attribute.kind in {"object", "object_collection", "scalar_collection"} and attribute.child_entity:
            return None
        kind, fmt = attribute.openapi_type, attribute.format
        if kind == "integer":
            return "INTEGER" if fmt == "int32" else "BIGINT"
        if kind == "number":
            return {"float": "REAL", "double": "DOUBLE PRECISION"}.get(fmt, "NUMERIC")
        if kind == "boolean":
            return "BOOLEAN"
        if kind == "string":
            return {"date": "DATE", "date-time": "TIMESTAMPTZ", "time": "TIME", "uuid": "UUID"}.get(fmt, "TEXT")
        return None

    @classmethod
    def _literal(cls, value: Any, sql_type: str | None = None) -> str:
        if value is None:
            return "NULL"
        if isinstance(value, bool):
            return "TRUE" if value else "FALSE"
        if isinstance(value, (int, float)):
            return str(value)
        if isinstance(value, (dict, list)):
            serialized = json.dumps(value, ensure_ascii=False).replace("'", "''")
            return f"'{serialized}'::jsonb"
        escaped = str(value).replace("'", "''")
        return f"'{escaped}'"

    @staticmethod
    def _q(identifier: str) -> str:
        return '"' + identifier.replace('"', '""') + '"'

    @staticmethod
    def _validate_identifier(identifier: str) -> str:
        if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", identifier):
            raise ValueError(f"Invalid PostgreSQL schema identifier: {identifier!r}")
        return identifier

    @staticmethod
    def _constraint_name(prefix: str, *parts: str) -> str:
        raw = "_".join([prefix, *parts])
        safe = re.sub(r"[^a-zA-Z0-9_]+", "_", raw).lower()
        if len(safe) > 63:
            suffix = hashlib.sha1(safe.encode("utf-8")).hexdigest()[:8]
            safe = safe[:54] + "_" + suffix
        return safe

    def _readme(self, count: int) -> str:
        return (
            "# Generated PostgreSQL DDL\n\n"
            f"Schema: `{self.schema_name}`. Tables: {count}.\n\n"
            "Run `all.sql` once against an empty PostgreSQL database. The generator "
            "enforces only explicit model keys and API-derived lookup keys. ID-shaped "
            "relationships without an enforced unique target key, incompatible types, "
            "and unsupported constraints are listed in `95_review.sql`. PostgreSQL's "
            "default foreign-key action is `NO ACTION`; no cascade behavior is inferred.\n\n"
            "Tables without an explicit or API-derived identifier receive a generated "
            "`cfbd_id` identity key. Inline objects and collections use owner foreign "
            "keys; arrays of referenced objects use generated link tables with a "
            "position column. Union values use `JSONB`. API ID-shaped relationships "
            "are enforced only when the target has a known unique API-derived key and "
            "the SQL types match.\n"
        )


def build_model_from_spec(spec_path: str | Path) -> RelationalModel:
    from write.relational_model import RelationalModelBuilder
    from write.schema_resolver import SchemaResolver

    spec = json.loads(Path(spec_path).read_text(encoding="utf-8"))
    return RelationalModelBuilder().build(SchemaResolver(spec).resolve_all_components())


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate PostgreSQL DDL from the CFBD OpenAPI specification.")
    parser.add_argument("--spec", type=Path, default=Path("schema/cfbd-openapi.json"))
    parser.add_argument("--output", type=Path, default=Path("sql/ddl_schema"))
    parser.add_argument("--schema-name", default="cfbd")
    args = parser.parse_args()

    model = build_model_from_spec(args.spec)
    generator = PostgresDDLGenerator(args.schema_name)
    files = generator.generate(model, args.output)
    table_count = sum(path.parent.name == "tables" for path in files)
    print(f"Generated {table_count} tables and {len(files)} files in {args.output}")
    print(f"Combined executable DDL: {args.output / 'all.sql'}")


if __name__ == "__main__":
    main()

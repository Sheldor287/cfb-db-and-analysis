from __future__ import annotations

import argparse
import re
from dataclasses import dataclass, field
from pathlib import Path


class ORMGenerationError(ValueError):
    """Raised when generated DDL contains syntax this ORM generator cannot map."""


@dataclass
class ColumnDef:
    name: str
    sql_type: str
    nullable: bool = True
    identity: bool = False
    identity_always: bool = True
    inline_primary_key: bool = False
    server_default: str | None = None


@dataclass
class TableDef:
    schema: str
    name: str
    columns: list[ColumnDef] = field(default_factory=list)
    constraints: list[tuple[str, str, tuple[str, ...], str | None]] = field(default_factory=list)
    indexes: list[tuple[str, tuple[str, ...]]] = field(default_factory=list)


class SQLAlchemyModelGenerator:
    """Generate declarative SQLAlchemy mappings from canonical generated DDL."""

    _CREATE_TABLE = re.compile(
        r'CREATE TABLE "(?P<schema>(?:[^"]|"")+)"\."(?P<table>(?:[^"]|"")+)" \(\n(?P<body>.*?)\n\);',
        re.DOTALL,
    )
    _ALTER_FK = re.compile(
        r'ALTER TABLE "(?P<schema>(?:[^"]|"")+)"\."(?P<table>(?:[^"]|"")+)"\s+'
        r'ADD CONSTRAINT "(?P<name>(?:[^"]|"")+)" FOREIGN KEY \("(?P<column>(?:[^"]|"")+)"\)\s+'
        r'REFERENCES "(?P<target_schema>(?:[^"]|"")+)"\."(?P<target_table>(?:[^"]|"")+)" '
        r'\("(?P<target_column>(?:[^"]|"")+)"\);'
    )
    _INDEX = re.compile(
        r'CREATE INDEX "(?P<name>(?:[^"]|"")+)" ON "(?P<schema>(?:[^"]|"")+)"\.'
        r'"(?P<table>(?:[^"]|"")+)" \("(?P<column>(?:[^"]|"")+)"\);'
    )
    _COLUMN = re.compile(r'^\s+"(?P<name>(?:[^"]|"")+)"\s+(?P<rest>.+)$')
    _CONSTRAINT = re.compile(r'^\s+CONSTRAINT "(?P<name>(?:[^"]|"")+)" (?P<body>.+)$')
    _SQL_TYPES = (
        "DOUBLE PRECISION", "TIMESTAMPTZ", "INTEGER", "BIGINT", "BOOLEAN", "NUMERIC",
        "JSONB", "TEXT", "DATE", "TIME", "REAL", "UUID",
    )

    def generate(self, ddl_path: str | Path, output_dir: str | Path) -> Path:
        ddl = Path(ddl_path).read_text(encoding="utf-8")
        tables = self._parse(ddl)
        output = Path(output_dir)
        output.mkdir(parents=True, exist_ok=True)
        model_path = output / "models.py"
        model_path.write_text(self._render(tables), encoding="utf-8")
        (output / "__init__.py").write_text(
            "from .models import Base\n\n__all__ = ['Base']\n", encoding="utf-8"
        )
        (output / "README.md").write_text(
            "# Generated SQLAlchemy models\n\n"
            "models.py is generated from sql/ddl_schema/all.sql. Regenerate the PostgreSQL DDL first, "
            "then run python -m write.sqlalchemy_generator. The mappings include the same tables, "
            "columns, keys, checks, foreign keys, and indexes as the DDL. Relationships are many-to-one "
            "ORM navigations for each emitted foreign key; normalized array link tables are represented "
            "as association classes.\n",
            encoding="utf-8",
        )
        return model_path

    def _parse(self, ddl: str) -> dict[tuple[str, str], TableDef]:
        tables: dict[tuple[str, str], TableDef] = {}
        for match in self._CREATE_TABLE.finditer(ddl):
            schema, name = self._unquote(match["schema"]), self._unquote(match["table"])
            table = TableDef(schema, name)
            for part in re.split(r",\n", match["body"]):
                if not part.strip():
                    continue
                constraint = self._CONSTRAINT.match(part)
                if constraint:
                    self._parse_table_constraint(table, self._unquote(constraint["name"]), constraint["body"])
                    continue
                column = self._COLUMN.match(part)
                if not column:
                    raise ORMGenerationError(f"Unsupported table definition in {schema}.{name}: {part!r}")
                rest = column["rest"]
                sql_type = next((candidate for candidate in self._SQL_TYPES if rest.startswith(candidate)), None)
                if sql_type is None:
                    raise ORMGenerationError(f"Unsupported SQL type in {schema}.{name}.{column['name']}: {rest!r}")
                tail = rest[len(sql_type):].strip()
                identity_match = re.search(r"GENERATED (ALWAYS|BY DEFAULT) AS IDENTITY", tail)
                default_match = re.search(r"\s+DEFAULT\s+(.+?)(?=\s+NOT NULL|$)", tail)
                table.columns.append(
                    ColumnDef(
                        self._unquote(column["name"]), sql_type,
                        nullable="NOT NULL" not in tail,
                        identity=identity_match is not None,
                        identity_always=bool(identity_match and identity_match.group(1) == "ALWAYS"),
                        inline_primary_key="PRIMARY KEY" in tail,
                        server_default=default_match.group(1).strip() if default_match else None,
                    )
                )
            tables[(schema, name)] = table

        if not tables:
            raise ORMGenerationError("No CREATE TABLE statements found in the DDL")
        for match in self._ALTER_FK.finditer(ddl):
            key = (self._unquote(match["schema"]), self._unquote(match["table"]))
            table = tables.get(key)
            if table is None:
                raise ORMGenerationError(f"Foreign key source table not found: {key}")
            target = ".".join(
                self._unquote(match[field])
                for field in ("target_schema", "target_table", "target_column")
            )
            table.constraints.append(
                ("foreign_key", self._unquote(match["name"]), (self._unquote(match["column"]),), target)
            )
        for match in self._INDEX.finditer(ddl):
            key = (self._unquote(match["schema"]), self._unquote(match["table"]))
            if key not in tables:
                raise ORMGenerationError(f"Index table not found: {key}")
            tables[key].indexes.append(
                (self._unquote(match["name"]), (self._unquote(match["column"]),))
            )
        return tables

    def _parse_table_constraint(self, table: TableDef, name: str, body: str) -> None:
        pk = re.match(r"PRIMARY KEY \((.+)\)$", body)
        unique = re.match(r"UNIQUE \((.+)\)$", body)
        check = re.match(r"CHECK \((.*)\)$", body)
        if pk:
            table.constraints.append(("primary_key", name, self._quoted_names(pk.group(1)), None))
        elif unique:
            table.constraints.append(("unique", name, self._quoted_names(unique.group(1)), None))
        elif check:
            table.constraints.append(("check", name, (), check.group(1)))
        else:
            raise ORMGenerationError(f"Unsupported constraint in {table.schema}.{table.name}: {body!r}")

    def _render(self, tables: dict[tuple[str, str], TableDef]) -> str:
        class_names = self._class_names(tables)
        lines = [
            "# Generated from sql/ddl_schema/all.sql; do not edit by hand.",
            "from __future__ import annotations",
            "",
            "from sqlalchemy import (",
            "    BigInteger, Boolean, CheckConstraint, Date, DateTime, Double, ForeignKeyConstraint,",
            "    Identity, Index, Integer, Numeric, PrimaryKeyConstraint, REAL, Text, Time,",
            "    UniqueConstraint, Uuid, text,",
            ")",
            "from sqlalchemy.dialects.postgresql import JSONB",
            "from sqlalchemy.orm import DeclarativeBase, mapped_column, relationship",
            "",
            "",
            "class Base(DeclarativeBase):",
            "    pass",
            "",
            "",
        ]
        for key in sorted(tables):
            table = tables[key]
            class_name = class_names[key]
            lines.extend([f"class {class_name}(Base):", f"    __tablename__ = {table.name!r}"])
            args = self._render_table_args(table)
            if args:
                lines.append("    __table_args__ = (")
                lines.extend(f"        {arg}," for arg in args)
                lines.append("    )")
            else:
                lines.append(f"    __table_args__ = {{'schema': {table.schema!r}}}")
            for column in table.columns:
                lines.append(f"    {self._py_name(column.name)} = {self._render_column(column)}")
            for relation in self._relationships(table, class_names):
                lines.append(relation)
            lines.extend(["", ""])
        return "\n".join(lines)

    def _render_table_args(self, table: TableDef) -> list[str]:
        args = [f"PrimaryKeyConstraint({', '.join(repr(x) for x in cols)}, name={name!r})"
                for kind, name, cols, _ in table.constraints if kind == "primary_key"]
        args.extend(f"UniqueConstraint({', '.join(repr(x) for x in cols)}, name={name!r})"
                    for kind, name, cols, _ in table.constraints if kind == "unique")
        args.extend(f"CheckConstraint({expr!r}, name={name!r})"
                    for kind, name, _, expr in table.constraints if kind == "check")
        for kind, name, cols, target in table.constraints:
            if kind == "foreign_key":
                args.append(
                    f"ForeignKeyConstraint({list(cols)!r}, [{target!r}], name={name!r})"
                )
        args.extend(f"Index({name!r}, {', '.join(repr(x) for x in cols)})"
                    for name, cols in table.indexes)
        args.append(f"{{'schema': {table.schema!r}}}")
        return args

    def _render_column(self, column: ColumnDef) -> str:
        types = {
            "INTEGER": "Integer", "BIGINT": "BigInteger", "REAL": "REAL",
            "DOUBLE PRECISION": "Double", "NUMERIC": "Numeric", "BOOLEAN": "Boolean",
            "TEXT": "Text", "DATE": "Date", "TIMESTAMPTZ": "DateTime(timezone=True)",
            "TIME": "Time", "UUID": "Uuid", "JSONB": "JSONB",
        }
        options: list[str] = []
        if column.identity:
            options.append(f"Identity(always={column.identity_always})")
        if column.inline_primary_key:
            options.append("primary_key=True")
        options.append(f"nullable={column.nullable}")
        if column.server_default is not None:
            options.append(f"server_default=text({column.server_default!r})")
        return f"mapped_column({column.name!r}, {types[column.sql_type]}, {', '.join(options)})"

    def _relationships(self, table: TableDef, class_names: dict[tuple[str, str], str]) -> list[str]:
        result: list[str] = []
        used: set[str] = {self._py_name(column.name) for column in table.columns}
        for kind, _, columns, target in table.constraints:
            if kind != "foreign_key":
                continue
            target_schema, target_table, _ = target.split(".")
            relation_name = self._relation_name(columns[0], target_table)
            base, suffix = relation_name, 2
            while relation_name in used:
                relation_name = f"{base}_{suffix}"
                suffix += 1
            used.add(relation_name)
            local_column = self._py_name(columns[0])
            target_class = class_names[(target_schema, target_table)]
            result.append(
                f"    {relation_name} = relationship({target_class!r}, foreign_keys=[{local_column}])"
            )
        return result

    @staticmethod
    def _relation_name(column: str, target_table: str) -> str:
        if column == "parent_row_id" or column.startswith("parent_row_id_"):
            return "parent"
        if column == "target_row_id":
            return "target"
        if column.endswith("_ref_id"):
            return column[:-7]
        if column.endswith("_id"):
            return column[:-3]
        if column == "id":
            return target_table
        return f"{target_table}_ref"

    @staticmethod
    def _py_name(name: str) -> str:
        reserved = {"class", "from", "pass", "raise", "return", "async", "await", "global", "lambda"}
        return name + "_" if name in reserved else re.sub(r"\W", "_", name)

    @staticmethod
    def _class_names(tables: dict[tuple[str, str], TableDef]) -> dict[tuple[str, str], str]:
        result: dict[tuple[str, str], str] = {}
        used: set[str] = set()
        for schema, table in sorted(tables):
            base = "".join(part.capitalize() for part in re.split(r"[^A-Za-z0-9]+", table)) or "Table"
            name, suffix = base, 2
            while name in used:
                name, suffix = f"{base}{suffix}", suffix + 1
            used.add(name)
            result[(schema, table)] = name
        return result

    @classmethod
    def _quoted_names(cls, value: str) -> tuple[str, ...]:
        return tuple(cls._unquote(part.strip().strip('"')) for part in value.split(","))

    @staticmethod
    def _unquote(value: str) -> str:
        return value.replace('""', '"')


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate SQLAlchemy mappings from generated PostgreSQL DDL.")
    parser.add_argument("--ddl", type=Path, default=Path("sql/ddl_schema/all.sql"))
    parser.add_argument("--output", type=Path, default=Path("sql/alchemy_schema"))
    args = parser.parse_args()
    path = SQLAlchemyModelGenerator().generate(args.ddl, args.output)
    print(f"Generated SQLAlchemy mappings in {path}")


if __name__ == "__main__":
    main()

from __future__ import annotations
import argparse, json, logging, os, re, sys, time
from datetime import date, datetime, time as time_value
from pathlib import Path
from typing import Any
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen

from dotenv import load_dotenv
from sqlalchemy import MetaData, Table, and_, create_engine, insert, inspect, select, update
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.sql.sqltypes import Date, DateTime, Time

from relational_model import RelationalModelBuilder
from schema_resolver import SchemaResolver


"""Load season data from CFBD into the generated ``cfbd`` PostgreSQL schema.

The loader reads the repository's OpenAPI document and relational model, so nested
objects and collections are stored in the same tables created by create_tables.py.
It makes requests sequentially and only sends ``classification=fbs`` to operations
that declare that query parameter in the local API specification.
"""

ROOT = Path(__file__).resolve().parents[1]
SPEC_PATH = ROOT / "schema" / "cfbd-openapi.json"
API_BASE = "https://api.collegefootballdata.com"
DEFAULT_YEARS = (2024, 2025, 2026)
SCHEMA_NAME = "cfbd"
LOG = logging.getLogger("cfbd_ingest")


def _component_name(ref: str | None) -> str | None:
    prefix = "#/components/schemas/"
    if not ref or not ref.startswith(prefix):
        return None
    return ref[len(prefix):].replace("~1", "/").replace("~0", "~")


def response_component(operation: dict[str, Any]) -> str | None:
    schema = (
        operation.get("responses", {})
        .get("200", {})
        .get("content", {})
        .get("application/json", {})
        .get("schema", {})
    )
    if "$ref" in schema:
        return _component_name(schema["$ref"])
    if schema.get("type") == "array" and isinstance(schema.get("items"), dict):
        return _component_name(schema["items"].get("$ref"))
    return None


def query_parameters(operation: dict[str, Any]) -> dict[str, dict[str, Any]]:
    return {
        item["name"]: item
        for item in operation.get("parameters", [])
        if item.get("in") == "query" and item.get("name")
    }


def route_parameters(path: str) -> list[str]:
    return re.findall(r"\{([^}]+)\}", path)


def snake(value: str) -> str:
    value = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", value)
    return re.sub(r"[^A-Za-z0-9]+", "_", value).strip("_").lower()


class CFBDIngestor:
    def __init__(self, years: tuple[int, ...], delay: float, retries: int) -> None:
        if not SPEC_PATH.exists():
            raise FileNotFoundError(f"OpenAPI specification not found: {SPEC_PATH}")
        self.spec = json.loads(SPEC_PATH.read_text(encoding="utf-8"))

        resolved = SchemaResolver(self.spec).resolve_all_components()
        self.model = RelationalModelBuilder().build(resolved)
        self.component_entities = {
            entity.source_schema: entity.name
            for entity in self.model.entities.values()
            if entity.is_component
        }
        self.years = years
        self.delay = max(0.0, delay)
        self.retries = max(0, retries)
        self.last_request_at = 0.0
        self.game_ids: list[int] = []
        self.calls = 0
        self.rows_written = 0
        self.failures = 0

    def connect(self):
        connection_string = os.getenv("CFB_CONN")
        if not connection_string:
            raise RuntimeError("CFB_CONN is not set. Add it to .env or the process environment.")
        engine = create_engine(connection_string, pool_pre_ping=True)
        inspector = inspect(engine)
        if not inspector.has_schema(SCHEMA_NAME):
            raise RuntimeError(f"PostgreSQL schema {SCHEMA_NAME!r} does not exist.")
        metadata = MetaData(schema=SCHEMA_NAME)
        metadata.reflect(bind=engine, schema=SCHEMA_NAME)
        return engine, {table.name: table for table in metadata.tables.values()}

    def _request(self, path: str, params: dict[str, Any]) -> Any:
        api_key = os.getenv("CFB_API")
        if not api_key:
            raise RuntimeError("CFB_API is not set. Add it to .env or the process environment.")
        url = f"{API_BASE}{path}"
        encoded = urlencode({key: value for key, value in params.items() if value is not None})
        if encoded:
            url += "?" + encoded
        request = Request(
            url,
            headers={
                "Authorization": f"Bearer {api_key}",
                "Accept": "application/json",
                "User-Agent": "cfb-schema-ingestor/1.0",
            },
        )

        wait = max(0.0, self.delay - (time.monotonic() - self.last_request_at))
        if wait:
            time.sleep(wait)
        self.last_request_at = time.monotonic()
        self.calls += 1

        for attempt in range(self.retries + 1):
            try:
                with urlopen(request, timeout=90) as response:
                    raw = response.read()
                if not raw:
                    return None
                return json.loads(raw.decode("utf-8"))
            except HTTPError as exc:
                retryable = exc.code == 429 or 500 <= exc.code <= 599
                if not retryable or attempt >= self.retries:
                    raise
                retry_after = exc.headers.get("Retry-After")
                pause = float(retry_after) if retry_after and retry_after.isdigit() else min(60, 2 ** attempt)
                LOG.warning("HTTP %s for %s; retrying in %.1fs", exc.code, path, pause)
                time.sleep(pause)
            except (URLError, TimeoutError) as exc:
                if attempt >= self.retries:
                    raise
                pause = min(60, 2 ** attempt)
                LOG.warning("Request error for %s (%s); retrying in %.1fs", path, exc, pause)
                time.sleep(pause)
        return None

    def _table_priority(self, entity_name: str) -> tuple[int, int, str]:
        files = ROOT / "sql" / "ddl_schema" / "tables"
        number = 9999
        for path in files.glob("[0-9][0-9][0-9][0-9]_*.sql"):
            stem = path.stem
            match = re.match(r"(\d{4})_(.+)$", stem)
            if match and match.group(2) == entity_name:
                number = int(match.group(1))
                break
        if number == 322:
            group = 0
        elif 238 <= number <= 304:
            group = 1
        elif number == 44:
            group = 2
        elif 66 <= number <= 71:
            group = 3
        elif 86 <= number <= 108 or 223 <= number <= 232:
            group = 4
        elif 125 <= number <= 130:
            group = 5
        elif 132 <= number <= 170:
            group = 6
        elif 1 <= number <= 41:
            group = 7
        elif any(word in entity_name for word in ("passing", "rushing", "receiving")):
            group = 8
        elif any(word in entity_name for word in ("coach", "field_goal", "kicking", "kicker")):
            group = 9
        else:
            group = 10
        return group, number, entity_name

    def operations(self) -> list[tuple[str, str, dict[str, Any], str]]:
        found: list[tuple[str, str, dict[str, Any], str]] = []
        all_paths = self.spec.get("paths", {})
        for path, methods in all_paths.items():
            operation = methods.get("get")
            if not isinstance(operation, dict):
                continue
            component = response_component(operation)
            entity_name = self.component_entities.get(component or "")
            if entity_name is None:
                continue
            # These endpoints expose live state rather than historical season data.
            if path in {"/scoreboard", "/live/plays"}:
                continue
            # Use the explicit FBS teams route instead of the unfiltered duplicate.
            if path == "/teams" and "/teams/fbs" in all_paths:
                continue
            found.append((path, operation.get("operationId", path), operation, entity_name))
        return sorted(found, key=lambda item: (self._table_priority(item[3]), item[1]))

    def request_plan(self, path: str, operation: dict[str, Any]) -> list[tuple[str, dict[str, Any]]]:
        params_meta = query_parameters(operation)
        placeholders = route_parameters(path)
        year_values: tuple[int | None, ...] = self.years if "year" in params_meta else (None,)
        plans: list[tuple[str, dict[str, Any]]] = []

        for year in year_values:
            base: dict[str, Any] = {}
            if year is not None:
                base["year"] = year
            if "classification" in params_meta:
                base["classification"] = "fbs"

            required_unhandled = [
                name for name, meta in params_meta.items()
                if meta.get("required") and name not in base and name not in {"id"}
            ]
            if required_unhandled:
                LOG.info("Skipping %s; required filters need explicit values: %s", path, ", ".join(required_unhandled))
                continue

            if placeholders:
                if any(name.lower() in {"gameid", "id"} for name in placeholders):
                    if not self.game_ids:
                        continue
                    for game_id in self.game_ids:
                        resolved = path
                        for placeholder in placeholders:
                            resolved = resolved.replace("{" + placeholder + "}", str(game_id))
                        plans.append((resolved, dict(base)))
                else:
                    LOG.info("Skipping %s; unsupported path parameters: %s", path, ", ".join(placeholders))
                continue

            # A few historical endpoints are keyed by one game rather than season.
            # Expand those over the game IDs collected by the prioritized /games call.
            if "year" not in params_meta and "gameId" in params_meta:
                plans.extend((path, {**base, "gameId": game_id}) for game_id in self.game_ids)
                continue
            if "year" not in params_meta and "id" in params_meta:
                plans.extend((path, {**base, "id": game_id}) for game_id in self.game_ids)
                continue

            if "id" in params_meta and params_meta["id"].get("required"):
                if self.game_ids:
                    plans.extend((path, {**base, "id": game_id}) for game_id in self.game_ids)
                continue
            plans.append((path, base))
        return plans

    @staticmethod
    def _source_value(payload: dict[str, Any], attribute: Any) -> Any:
        if attribute.source_name in payload:
            return payload[attribute.source_name]
        if attribute.name in payload:
            return payload[attribute.name]
        return payload.get(snake(attribute.source_name))

    @staticmethod
    def _coerce(value: Any, column: Any) -> Any:
        if value is None:
            return None
        if isinstance(column.type, DateTime) and isinstance(value, str):
            return datetime.fromisoformat(value.replace("Z", "+00:00"))
        if isinstance(column.type, Date) and not isinstance(column.type, DateTime) and isinstance(value, str):
            return date.fromisoformat(value[:10])
        if isinstance(column.type, Time) and isinstance(value, str):
            return time_value.fromisoformat(value.replace("Z", "+00:00"))
        if isinstance(column.type, JSONB) and not isinstance(value, (dict, list)):
            return value
        return value

    def _upsert_row(self, conn: Any, table: Table, values: dict[str, Any]) -> int | None:
        values = {key: self._coerce(value, table.c[key]) for key, value in values.items() if key in table.c}
        # Generated identity columns are never supplied by the API.
        values.pop("cfbd_id", None)
        if not values:
            return None

        # Prefer the API's stable id (scoped by season/game where present) so
        # rerunning a smaller update refreshes an existing record instead of duplicating it.
        natural = [key for key in ("id", "season", "year", "game_id", "team_id") if key in values]
        if "id" in values:
            natural = ["id"] + [key for key in ("season", "game_id") if key in values]
        elif table.primary_key and all(key in values for key in table.primary_key.columns.keys()):
            natural = list(table.primary_key.columns.keys())

        identity = table.c.get("cfbd_id")
        if natural and identity is not None:
            predicate = and_(*(table.c[key].is_not_distinct_from(values[key]) for key in natural))
            existing = conn.execute(select(identity).where(predicate).limit(1)).scalar_one_or_none()
            if existing is not None:
                conn.execute(update(table).where(identity == existing).values(**values))
                return int(existing)

        statement = insert(table).values(**values)
        if identity is not None:
            result = conn.execute(statement.returning(identity)).scalar_one_or_none()
            return int(result) if result is not None else None
        conn.execute(statement)
        return None

    def _insert_entity(
        self,
        conn: Any,
        tables: dict[str, Table],
        entity_name: str,
        payload: Any,
        parent_id: int | None = None,
        collection_position: int | None = None,
        recursion: frozenset[int] = frozenset(),
    ) -> int | None:
        if not isinstance(payload, dict) or entity_name not in self.model.entities or entity_name not in tables:
            return None
        marker = id(payload)
        if marker in recursion:
            return None
        recursion = recursion | {marker}
        entity = self.model.entities[entity_name]
        table = tables[entity_name]
        row: dict[str, Any] = {}
        deferred: list[tuple[Any, Any]] = []

        for attribute in entity.attributes:
            value = self._source_value(payload, attribute)
            if attribute.kind in {"scalar", "union", "recursive_reference"}:
                if value is not None or attribute.name in payload or attribute.source_name in payload:
                    row[attribute.name] = value
            elif attribute.kind in {"object", "object_collection", "scalar_collection"} and attribute.child_entity:
                child_entity = self.model.entities.get(attribute.child_entity)
                if child_entity is None or value is None:
                    continue
                if attribute.kind == "object" and child_entity.parent_entity != entity_name:
                    child_id = self._insert_entity(conn, tables, child_entity.name, value, recursion=recursion)
                    if child_id is not None:
                        reference_column = f"{attribute.name}_ref_id"
                        if reference_column in table.c:
                            row[reference_column] = child_id
                else:
                    deferred.append((attribute, value))

        if entity.parent_entity is not None and "parent_row_id" in table.c and parent_id is not None:
            row["parent_row_id"] = parent_id
        if collection_position is not None and "collection_position" in table.c:
            row["collection_position"] = collection_position

        row_id = self._upsert_row(conn, table, row)
        if row_id is None:
            return None
        self.rows_written += 1

        for attribute, value in deferred:
            child_entity = self.model.entities[attribute.child_entity]
            if attribute.kind == "object":
                self._insert_entity(conn, tables, child_entity.name, value, parent_id=row_id, recursion=recursion)
                continue
            if not isinstance(value, list):
                continue
            if child_entity.parent_entity == entity_name:
                for position, item in enumerate(value):
                    if attribute.kind == "scalar_collection":
                        item = {"position": position, "value": item}
                    self._insert_entity(
                        conn, tables, child_entity.name, item,
                        parent_id=row_id, collection_position=position, recursion=recursion,
                    )
            else:
                link_name = f"link_{entity_name}_{attribute.name}"
                link_table = tables.get(link_name)
                if link_table is None:
                    LOG.warning("No association table %s for %s.%s", link_name, entity_name, attribute.name)
                    continue
                for position, item in enumerate(value):
                    target_id = self._insert_entity(conn, tables, child_entity.name, item, recursion=recursion)
                    if target_id is not None:
                        self._upsert_row(conn, link_table, {
                            "parent_row_id": row_id,
                            "collection_position": position,
                            "target_row_id": target_id,
                        })
        return row_id

    def persist(self, conn: Any, tables: dict[str, Table], component: str, data: Any) -> int:
        entity_name = self.component_entities.get(component)
        if entity_name is None:
            return 0
        items = data if isinstance(data, list) else [data]
        inserted = 0
        for item in items:
            if not isinstance(item, dict):
                continue
            try:
                with conn.begin_nested():
                    self._insert_entity(conn, tables, entity_name, item)
                inserted += 1
                if entity_name == "game" and isinstance(item.get("id"), int):
                    self.game_ids.append(item["id"])
            except Exception as exc:  # one malformed API row must not stop the backfill
                self.failures += 1
                LOG.warning("Skipped %s row (%s): %s", entity_name, item.get("id", "no id"), exc)
        return inserted

    def run(self, dry_run: bool = False, max_calls: int | None = None) -> None:
        operations = self.operations()
        if dry_run:
            planned = 0
            for path, operation_id, operation, entity in operations:
                if route_parameters(path):
                    continue
                params = query_parameters(operation)
                planned += len(self.years) if "year" in params else 1
                LOG.info("%2d %s -> %s (%s)", self._table_priority(entity)[0], operation_id, entity, path)
            LOG.info("Dry run: %d base requests before per-game endpoints; no API or database calls made.", planned)
            return

        engine, tables = self.connect()
        try:
            for path, operation_id, operation, component_entity in operations:
                component = response_component(operation)
                if not component:
                    continue
                plans = self.request_plan(path, operation)
                for request_path, params in plans:
                    if max_calls is not None and self.calls >= max_calls:
                        LOG.warning("Reached --max-calls=%d; stopping.", max_calls)
                        break
                    try:
                        data = self._request(request_path, params)
                        with engine.begin() as conn:
                            count = self.persist(conn, tables, component, data)
                        LOG.info("%s %s %s -> %d rows", operation_id, request_path, params, count)
                    except Exception as exc:
                        self.failures += 1
                        LOG.error("Failed %s %s %s: %s", operation_id, request_path, params, exc)
                if max_calls is not None and self.calls >= max_calls:
                    break
        finally:
            engine.dispose()
        LOG.info(
            "Done: %d API calls, %d root records handled, %d failed rows/requests.",
            self.calls, self.rows_written, self.failures,
        )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--years", nargs="+", type=int, default=list(DEFAULT_YEARS))
    parser.add_argument("--delay-seconds", type=float, default=1.0, help="Minimum spacing between API requests.")
    parser.add_argument("--retries", type=int, default=4, help="Retries for throttling, server errors, and timeouts.")
    parser.add_argument("--max-calls", type=int, help="Optional safety cap for a partial run.")
    parser.add_argument("--dry-run", action="store_true", help="List mapped operations without calling the API or database.")
    args = parser.parse_args()

    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
    load_dotenv(ROOT / ".env")
    try:
        ingestor = CFBDIngestor(tuple(args.years), args.delay_seconds, args.retries)
        ingestor.run(dry_run=args.dry_run, max_calls=args.max_calls)
    except Exception as exc:
        LOG.error("Ingestion stopped: %s", exc)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())

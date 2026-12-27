from __future__ import annotations
from sqlalchemy import Integer, BigInteger, Float, Boolean, Text, DateTime, Date, Time, Numeric, JSON
from pathlib import Path
import json


class APIParser:
    """ Parser for OpenAPI specification JSON files that extracts schemas, paths, and version information """
    def __init__(self, filepath: str):
        self.filepath = Path(filepath)
        self.data = self._load_json()
        self.schemas = self.data.get("components", {}).get("schemas", {})
        self.paths = self.data.get("paths", {})
        self._validate_data()

    def _load_json(self):
        """Load and return the JSON data from the specified file path."""
        with self.filepath.open('r', encoding='utf-8') as f:
            return json.load(f)

    def _validate_data(self):
        """Validate the loaded OpenAPI specification data."""
        if "openapi" not in self.data:
            raise ValueError("Invalid OpenAPI specification: 'openapi' field is missing")
        if not self.data.get("info", {}).get("version"):
            raise ValueError("Invalid OpenAPI specification: 'info.version' field is missing")

    @property
    def version(self):
        return self.data.get("info", {}).get("version")

    def get_schema(self, name: str):
        if name not in self.schemas:
            raise KeyError(f"Schema '{name}' not found")
        return self.schemas[name]

    def resolve_ref(self, ref):
        """ Resolve an internal OpenAPI JSON pointer.
        Example: #/components/schemas/PlayerWeightedEPA
        """
        if not ref.startswith("#/"):
            raise ValueError(f"External reference unsupported: {ref}")
        parts = ref[2:].split("/")
        # Decode JSON Pointer escape sequences.
        parts = [part.replace("~1", "/").replace("~0", "~") for part in parts]
        result = self.data
        for part in parts:
            result = result[part]
        return result

    def get_endpoints(self):
        """Extract and return a list of API endpoints with their details."""
        endpoints = []
        for path, methods in self.paths.items():
            for method, operation in methods.items():
                if method.lower() not in {"get", "post", "put", "patch", "delete"}:
                    continue
                response = (
                    operation.get("responses", {})
                    .get("200", {})
                    .get("content", {})
                    .get("application/json", {})
                    .get("schema")
                )
                endpoints.append({
                    "path": path,
                    "method": method.upper(),
                    "operation_id": operation.get("operationId"),
                    "tags": operation.get("tags", []),
                    "description": operation.get("description"),
                    "response_schema": response
                })
        return endpoints

    def summary(self):
        return {
            "openapi_version": self.data.get("openapi"),
            "api_version": self.version,
            "num_schemas": len(self.schemas),
            "num_paths": len(self.paths),
            "num_endpoints": len(self.get_endpoints())
        }


class TypeMapper:

    SQL_TYPE_MAP = {
        ("integer", "int32"): "INTEGER",
        ("integer", "int64"): "BIGINT",
        ("number", "float"): "REAL",
        ("number", "double"): "DOUBLE PRECISION",
        ("boolean", None): "BOOLEAN",
        ("string", None): "TEXT",
        ("string", "date"): "DATE",
        ("string", "date-time"): "TIMESTAMPTZ",
        ("string", "time"): "TIME"
    }

    ORM_TYPE_MAP = {
        ("integer", "int32"): Integer,
        ("integer", "int64"): BigInteger,
        ("number", "float"): Float,
        ("number", "double"): Float,
        ("boolean", None): Boolean,
        ("string", None): Text,
        ("string", "date"): Date,
        ("string", "date-time"): DateTime,
        ("string", "time"): Time
    }

    @classmethod
    def map_type(cls, schema):
        # Extract OpenAPI type and format from the schema.
        data_type = schema.get("type")
        data_format = schema.get("format")
        key = (data_type, data_format)
        if key in cls.SQL_TYPE_MAP:
            return {"postgres": cls.SQL_TYPE_MAP[key], "sqlalchemy": cls.ORM_TYPE_MAP[key]}
        # Handle integer or number without explicit formats.
        if data_type == "integer":
            return {"postgres": "BIGINT", "sqlalchemy": BigInteger}
        if data_type == "number":
            return {"postgres": "NUMERIC", "sqlalchemy": Numeric}
        if data_type == "string":
            return {"postgres": "TEXT", "sqlalchemy": Text}
        if data_type == "array":
            return {"postgres": None, "sqlalchemy": None}
        if data_type == "object":
            return {"postgres": None, "sqlalchemy": None}
        if data_type == "boolean":
            return {"postgres": "BOOLEAN", "sqlalchemy": Boolean}
        raise ValueError(f"Unsupported OpenAPI type: {schema}")

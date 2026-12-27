from __future__ import annotations
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
SCHEMA_PATH = ROOT / "schema" / "cfbd-openapi.json"
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from write.logger import get_logger
from write.api_parser import APIParser


def main():
    parser = APIParser(SCHEMA_PATH)
    logger = get_logger(__name__)
    logger.info("Parsing OpenAPI schema from %s", SCHEMA_PATH)
    logger.info("Specification Summary:")
    logger.info("%s", parser.summary())

    for endpoint in parser.get_endpoints():
        logger.info("Endpoint: %s", endpoint)
        for item in parser.get_endpoints():
            logger.info("  Path %s", item.get("path"))
            logger.info("  Method: %s", item.get("method"))
            logger.info("  Description: %s", item.get("description"))
            logger.info("  Responses: %s", item.get("response_schema"))
        logger.info("") 

if __name__ == "__main__":
    main()


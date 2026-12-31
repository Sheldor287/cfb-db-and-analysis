import os
import sqlalchemy as sqla
from pathlib import Path
from dotenv import load_dotenv

if __name__ == "__main__":
    load_dotenv()
    sql_file_path = Path(__file__).parents[1]/"sql"/"ddl_schema"/"all.sql"
    engine = sqla.create_engine(os.getenv("CFB_CONN"))
    with engine.connect() as conn:
        with open(sql_file_path, "r") as f:
            sql = f.read()
        conn.execute(sqla.text(sql))



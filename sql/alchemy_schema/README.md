# Generated SQLAlchemy models

models.py is generated from sql/ddl_schema/all.sql. Regenerate the PostgreSQL DDL first, then run python -m write.sqlalchemy_generator. The mappings include the same tables, columns, keys, checks, foreign keys, and indexes as the DDL. Relationships are many-to-one ORM navigations for each emitted foreign key; normalized array link tables are represented as association classes.

## To Remake:

`python -m write.sqlalchemy_generator --ddl sql/ddl_schema/all.sql --output sql/alchemy_schema`


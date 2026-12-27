# Generated PostgreSQL DDL

Schema: `cfbd`. Tables: 369.

Run `all.sql` once against an empty PostgreSQL database. The generator enforces only explicit model keys and API-derived lookup keys. ID-shaped relationships without an enforced unique target key, incompatible types, and unsupported constraints are listed in `95_review.sql`. PostgreSQL's default foreign-key action is `NO ACTION`; no cascade behavior is inferred.

Tables without an explicit or API-derived identifier receive a generated `cfbd_id` identity key. Inline objects and collections use owner foreign keys; arrays of referenced objects use generated link tables with a position column. Union values use `JSONB`. API ID-shaped relationships are enforced only when the target has a known unique API-derived key and the SQL types match.

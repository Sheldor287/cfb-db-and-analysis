-- Source: ConferenceSP.defense.havoc
CREATE TABLE "cfbd"."conference_sp_defense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

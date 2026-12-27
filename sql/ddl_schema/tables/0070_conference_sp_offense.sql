-- Source: ConferenceSP.offense
CREATE TABLE "cfbd"."conference_sp_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "pace" DOUBLE PRECISION,
  "run_rate" DOUBLE PRECISION,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success" DOUBLE PRECISION,
  "rating" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

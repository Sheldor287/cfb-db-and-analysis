-- Source: TeamSP.defense
CREATE TABLE "cfbd"."team_sp_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success" DOUBLE PRECISION,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

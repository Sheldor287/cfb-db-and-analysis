-- Source: TeamFPI.efficiencies
CREATE TABLE "cfbd"."team_fpi_efficiencies" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams" DOUBLE PRECISION,
  "defense" DOUBLE PRECISION,
  "offense" DOUBLE PRECISION,
  "overall" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

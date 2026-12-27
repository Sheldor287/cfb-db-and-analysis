-- Source: TeamSeasonPlayerPpaValues
CREATE TABLE "cfbd"."team_season_player_ppa_values" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "all" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing_downs" DOUBLE PRECISION
);

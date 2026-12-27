-- Source: TeamSeasonPlayerUsage.usage
CREATE TABLE "cfbd"."team_season_player_usage_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "overall" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

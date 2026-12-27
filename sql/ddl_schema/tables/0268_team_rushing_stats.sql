-- Source: TeamRushingStats
CREATE TABLE "cfbd"."team_rushing_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "power_success" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_average" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_average" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_average" DOUBLE PRECISION NOT NULL
);

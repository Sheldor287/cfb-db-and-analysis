-- Source: TeamSeasonAdvancedStats.defense
CREATE TABLE "cfbd"."team_season_advanced_stats_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL,
  "total_opportunies" INTEGER NOT NULL,
  "open_field_yards_total" INTEGER NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "power_rush_attempts" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

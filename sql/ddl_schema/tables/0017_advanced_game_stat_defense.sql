-- Source: AdvancedGameStat.defense
CREATE TABLE "cfbd"."advanced_game_stat_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "open_field_yards_total" INTEGER,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.defense.havoc
CREATE TABLE "cfbd"."advanced_season_stat_defense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

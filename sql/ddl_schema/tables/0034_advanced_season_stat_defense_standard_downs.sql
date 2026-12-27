-- Source: AdvancedSeasonStat.defense.standardDowns
CREATE TABLE "cfbd"."advanced_season_stat_defense_standard_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

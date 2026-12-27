-- Source: AdvancedSeasonStat.offense.fieldPosition
CREATE TABLE "cfbd"."advanced_season_stat_offense_field_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "average_predicted_points" DOUBLE PRECISION,
  "average_start" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSeasonPredictedPointsAdded.averagePPA
CREATE TABLE "cfbd"."player_season_predicted_points_added_average_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "all" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

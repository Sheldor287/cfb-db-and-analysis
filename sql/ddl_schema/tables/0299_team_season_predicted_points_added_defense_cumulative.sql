-- Source: TeamSeasonPredictedPointsAdded.defense.cumulative
CREATE TABLE "cfbd"."team_season_predicted_points_added_defense_cumulative" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

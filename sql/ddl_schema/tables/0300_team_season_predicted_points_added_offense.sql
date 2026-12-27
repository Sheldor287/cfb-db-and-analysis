-- Source: TeamSeasonPredictedPointsAdded.offense
CREATE TABLE "cfbd"."team_season_predicted_points_added_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "third_down" DOUBLE PRECISION NOT NULL,
  "second_down" DOUBLE PRECISION NOT NULL,
  "first_down" DOUBLE PRECISION NOT NULL,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "overall" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

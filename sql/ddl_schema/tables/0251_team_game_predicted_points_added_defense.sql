-- Source: TeamGamePredictedPointsAdded.defense
CREATE TABLE "cfbd"."team_game_predicted_points_added_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "third_down" DOUBLE PRECISION NOT NULL,
  "second_down" DOUBLE PRECISION NOT NULL,
  "first_down" DOUBLE PRECISION NOT NULL,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "overall" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

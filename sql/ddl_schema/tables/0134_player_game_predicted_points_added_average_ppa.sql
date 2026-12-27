-- Source: PlayerGamePredictedPointsAdded.averagePPA
CREATE TABLE "cfbd"."player_game_predicted_points_added_average_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "all" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

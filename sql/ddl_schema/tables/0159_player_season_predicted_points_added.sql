-- Source: PlayerSeasonPredictedPointsAdded
CREATE TABLE "cfbd"."player_season_predicted_points_added" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

-- Source: TeamSeasonPredictedPointsAdded
CREATE TABLE "cfbd"."team_season_predicted_points_added" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "conference" TEXT NOT NULL,
  "team" TEXT NOT NULL
);

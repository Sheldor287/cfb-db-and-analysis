-- Source: TeamGamePredictedPointsAdded
CREATE TABLE "cfbd"."team_game_predicted_points_added" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  CONSTRAINT "ck_team_game_predicted_points_added_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

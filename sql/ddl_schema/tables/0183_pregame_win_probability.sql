-- Source: PregameWinProbability
CREATE TABLE "cfbd"."pregame_win_probability" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "game_id" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "away_team" TEXT NOT NULL,
  "spread" DOUBLE PRECISION NOT NULL,
  "home_win_probability" DOUBLE PRECISION NOT NULL,
  CONSTRAINT "ck_pregame_win_probability_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

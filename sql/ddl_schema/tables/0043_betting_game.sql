-- Source: BettingGame
CREATE TABLE "cfbd"."betting_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "home_team_id" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "home_conference" TEXT,
  "home_classification" TEXT,
  "home_score" INTEGER,
  "away_team_id" INTEGER NOT NULL,
  "away_team" TEXT NOT NULL,
  "away_conference" TEXT,
  "away_classification" TEXT,
  "away_score" INTEGER,
  CONSTRAINT "ck_betting_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_betting_game_home_classification_enum" CHECK ("home_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii')),
  CONSTRAINT "ck_betting_game_away_classification_enum" CHECK ("away_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

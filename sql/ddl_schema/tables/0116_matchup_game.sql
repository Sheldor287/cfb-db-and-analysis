-- Source: MatchupGame
CREATE TABLE "cfbd"."matchup_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "date" TEXT NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "venue" TEXT,
  "home_team" TEXT NOT NULL,
  "home_score" INTEGER,
  "away_team" TEXT NOT NULL,
  "away_score" INTEGER,
  "winner" TEXT
);

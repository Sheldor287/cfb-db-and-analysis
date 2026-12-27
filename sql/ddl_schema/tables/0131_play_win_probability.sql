-- Source: PlayWinProbability
CREATE TABLE "cfbd"."play_win_probability" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "play_id" TEXT NOT NULL,
  "play_text" TEXT NOT NULL,
  "home_id" INTEGER NOT NULL,
  "home" TEXT NOT NULL,
  "away_id" INTEGER NOT NULL,
  "away" TEXT NOT NULL,
  "spread" DOUBLE PRECISION NOT NULL,
  "home_ball" BOOLEAN NOT NULL,
  "home_score" INTEGER NOT NULL,
  "away_score" INTEGER NOT NULL,
  "yard_line" INTEGER NOT NULL,
  "down" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "home_win_probability" DOUBLE PRECISION NOT NULL,
  "play_number" INTEGER NOT NULL
);

-- Source: LiveGameDrive
CREATE TABLE "cfbd"."live_game_drive" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "offense_id" INTEGER NOT NULL,
  "offense" TEXT NOT NULL,
  "defense_id" INTEGER NOT NULL,
  "defense" TEXT NOT NULL,
  "play_count" INTEGER NOT NULL,
  "yards" INTEGER NOT NULL,
  "start_period" INTEGER NOT NULL,
  "start_clock" TEXT,
  "start_yards_to_goal" INTEGER NOT NULL,
  "end_period" INTEGER,
  "end_clock" TEXT,
  "end_yards_to_goal" INTEGER,
  "duration" TEXT,
  "scoring_opportunity" BOOLEAN NOT NULL,
  "result" TEXT NOT NULL,
  "points_gained" INTEGER NOT NULL
);

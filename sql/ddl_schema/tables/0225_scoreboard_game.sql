-- Source: ScoreboardGame
CREATE TABLE "cfbd"."scoreboard_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "start_time_tbd" BOOLEAN NOT NULL,
  "tv" TEXT,
  "neutral_site" BOOLEAN NOT NULL,
  "conference_game" BOOLEAN NOT NULL,
  "status" TEXT NOT NULL,
  "period" INTEGER,
  "clock" TEXT,
  "situation" TEXT,
  "possession" TEXT,
  "last_play" TEXT,
  CONSTRAINT "ck_scoreboard_game_status_enum" CHECK ("status" IN ('scheduled', 'in_progress', 'completed'))
);

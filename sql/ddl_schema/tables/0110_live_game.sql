-- Source: LiveGame
CREATE TABLE "cfbd"."live_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "status" TEXT NOT NULL,
  "period" INTEGER,
  "clock" TEXT NOT NULL,
  "possession" TEXT NOT NULL,
  "down" INTEGER,
  "distance" INTEGER,
  "yards_to_goal" INTEGER
);

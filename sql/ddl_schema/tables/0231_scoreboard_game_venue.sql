-- Source: ScoreboardGame.venue
CREATE TABLE "cfbd"."scoreboard_game_venue" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "state" TEXT,
  "city" TEXT,
  "name" TEXT,
  "parent_row_id" BIGINT NOT NULL
);

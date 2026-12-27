-- Source: RushingPlayClock
CREATE TABLE "cfbd"."rushing_play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "minutes" INTEGER NOT NULL,
  "seconds" INTEGER NOT NULL
);

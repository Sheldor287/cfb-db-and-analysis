-- Source: PassingPlayClock
CREATE TABLE "cfbd"."passing_play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "minutes" INTEGER NOT NULL,
  "seconds" INTEGER NOT NULL
);

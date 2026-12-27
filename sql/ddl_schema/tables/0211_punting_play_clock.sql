-- Source: PuntingPlayClock
CREATE TABLE "cfbd"."punting_play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "minutes" INTEGER NOT NULL,
  "seconds" INTEGER NOT NULL
);

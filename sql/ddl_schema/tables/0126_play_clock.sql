-- Source: Play.clock
CREATE TABLE "cfbd"."play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" INTEGER,
  "minutes" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

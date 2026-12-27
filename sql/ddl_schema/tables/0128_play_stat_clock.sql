-- Source: PlayStat.clock
CREATE TABLE "cfbd"."play_stat_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" DOUBLE PRECISION,
  "minutes" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

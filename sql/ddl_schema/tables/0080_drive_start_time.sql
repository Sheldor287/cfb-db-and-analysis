-- Source: Drive.startTime
CREATE TABLE "cfbd"."drive_start_time" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" INTEGER,
  "minutes" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

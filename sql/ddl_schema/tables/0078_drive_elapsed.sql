-- Source: Drive.elapsed
CREATE TABLE "cfbd"."drive_elapsed" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" INTEGER,
  "minutes" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

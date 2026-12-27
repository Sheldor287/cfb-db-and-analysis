-- Source: StatsByQuarter
CREATE TABLE "cfbd"."stats_by_quarter" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "total" DOUBLE PRECISION NOT NULL,
  "quarter1" DOUBLE PRECISION,
  "quarter2" DOUBLE PRECISION,
  "quarter3" DOUBLE PRECISION,
  "quarter4" DOUBLE PRECISION
);

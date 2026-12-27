-- Source: ConferenceSP
CREATE TABLE "cfbd"."conference_sp" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "conference" TEXT NOT NULL,
  "rating" DOUBLE PRECISION NOT NULL,
  "second_order_wins" DOUBLE PRECISION,
  "sos" DOUBLE PRECISION
);

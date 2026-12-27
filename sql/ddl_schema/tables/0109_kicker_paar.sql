-- Source: KickerPAAR
CREATE TABLE "cfbd"."kicker_paar" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "paar" DOUBLE PRECISION NOT NULL,
  "attempts" INTEGER NOT NULL
);

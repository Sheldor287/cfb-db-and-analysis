-- Source: PreviewKickerPaar
CREATE TABLE "cfbd"."preview_kicker_paar" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "paar" DOUBLE PRECISION NOT NULL,
  "attempts" INTEGER
);

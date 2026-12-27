-- Source: Pick_KickerPAAR.Exclude_keyofKickerPAAR.attempts__
CREATE TABLE "cfbd"."pick_kicker_paar_exclude_keyof_kicker_paar_attempts" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "paar" DOUBLE PRECISION NOT NULL
);

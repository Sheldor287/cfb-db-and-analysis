-- Source: PlayerWeightedEPA
CREATE TABLE "cfbd"."player_weighted_epa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "wepa" DOUBLE PRECISION NOT NULL,
  "plays" INTEGER NOT NULL
);

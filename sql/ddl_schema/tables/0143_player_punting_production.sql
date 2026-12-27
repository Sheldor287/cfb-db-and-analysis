-- Source: PlayerPuntingProduction
CREATE TABLE "cfbd"."player_punting_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "punts" INTEGER NOT NULL,
  "punt_yards_available" INTEGER NOT NULL,
  "punt_yards" INTEGER,
  "yards_per_punt" DOUBLE PRECISION,
  "longest_punt" INTEGER,
  "punts50_plus" INTEGER NOT NULL,
  "net_punt_yards_available" INTEGER NOT NULL,
  "net_punt_yards" INTEGER,
  "net_yards_per_punt" DOUBLE PRECISION,
  "touchbacks" INTEGER NOT NULL,
  "fair_catches" INTEGER NOT NULL,
  "out_of_bounds" INTEGER NOT NULL,
  "downed" INTEGER NOT NULL,
  "inside20" INTEGER NOT NULL,
  "blocked" INTEGER NOT NULL
);

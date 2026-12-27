-- Source: PlayerPuntReturnProduction
CREATE TABLE "cfbd"."player_punt_return_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "returns" INTEGER NOT NULL,
  "return_yards_available" INTEGER NOT NULL,
  "return_yards" INTEGER,
  "yards_per_return" DOUBLE PRECISION,
  "longest_return" INTEGER,
  "returns20_plus" INTEGER NOT NULL,
  "return_touchdowns" INTEGER NOT NULL,
  "fair_catches" INTEGER NOT NULL,
  "muffs" INTEGER NOT NULL,
  "blocks" INTEGER NOT NULL
);

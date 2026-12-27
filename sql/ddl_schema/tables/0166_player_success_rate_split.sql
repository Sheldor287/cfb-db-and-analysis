-- Source: PlayerSuccessRateSplit
CREATE TABLE "cfbd"."player_success_rate_split" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "plays" INTEGER NOT NULL,
  "successes" INTEGER NOT NULL,
  "success_rate" DOUBLE PRECISION
);

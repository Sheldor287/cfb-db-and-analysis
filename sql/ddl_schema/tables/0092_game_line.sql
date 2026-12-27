-- Source: GameLine
CREATE TABLE "cfbd"."game_line" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "provider" TEXT NOT NULL,
  "spread" DOUBLE PRECISION,
  "formatted_spread" TEXT NOT NULL,
  "spread_open" DOUBLE PRECISION,
  "over_under" DOUBLE PRECISION,
  "over_under_open" DOUBLE PRECISION,
  "home_moneyline" DOUBLE PRECISION,
  "away_moneyline" DOUBLE PRECISION
);

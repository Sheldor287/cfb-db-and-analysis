-- Source: SelectedOdds
CREATE TABLE "cfbd"."selected_odds" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "provider_id" INTEGER NOT NULL,
  "provider" TEXT NOT NULL,
  "spread" DOUBLE PRECISION,
  "over_under" DOUBLE PRECISION,
  "home_moneyline" DOUBLE PRECISION,
  "away_moneyline" DOUBLE PRECISION,
  CONSTRAINT "ck_selected_odds_provider_enum" CHECK ("provider" IN ('DraftKings', 'Bovada'))
);

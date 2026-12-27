-- Source: TeamRecords
CREATE TABLE "cfbd"."team_records" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "classification" TEXT,
  "conference" TEXT NOT NULL,
  "division" TEXT NOT NULL,
  "expected_wins" DOUBLE PRECISION,
  "total_ref_id" BIGINT NOT NULL,
  "conference_games_ref_id" BIGINT NOT NULL,
  "home_games_ref_id" BIGINT NOT NULL,
  "away_games_ref_id" BIGINT NOT NULL,
  "neutral_site_games_ref_id" BIGINT NOT NULL,
  "regular_season_ref_id" BIGINT NOT NULL,
  "postseason_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_records_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

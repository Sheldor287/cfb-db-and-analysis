-- Source: TeamSeasonStatRankings
CREATE TABLE "cfbd"."team_season_stat_rankings" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" DOUBLE PRECISION NOT NULL,
  "season" DOUBLE PRECISION NOT NULL,
  "division" TEXT NOT NULL,
  "division_team_count" DOUBLE PRECISION NOT NULL,
  "calculated_at" TEXT NOT NULL,
  "expires_at" TEXT NOT NULL,
  "source_updated_at" TEXT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_season_stat_rankings_division_enum" CHECK ("division" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

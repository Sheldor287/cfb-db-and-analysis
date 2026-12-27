-- Source: TeamSeasonOverview
CREATE TABLE "cfbd"."team_season_overview" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "advanced_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT,
  "rushing_ref_id" BIGINT,
  "stat_rankings_ref_id" BIGINT,
  "season" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL
);

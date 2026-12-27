-- Source: TeamSeasonAdvancedStats
CREATE TABLE "cfbd"."team_season_advanced_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

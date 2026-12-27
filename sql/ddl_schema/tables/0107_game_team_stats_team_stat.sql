-- Source: GameTeamStatsTeamStat
CREATE TABLE "cfbd"."game_team_stats_team_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "category" TEXT NOT NULL,
  "stat" TEXT NOT NULL
);

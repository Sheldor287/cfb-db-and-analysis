-- Source: GameTeamStatsTeam
CREATE TABLE "cfbd"."game_team_stats_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "home_away" TEXT NOT NULL,
  "points" INTEGER,
  CONSTRAINT "ck_game_team_stats_team_home_away_enum" CHECK ("home_away" IN ('home', 'away'))
);

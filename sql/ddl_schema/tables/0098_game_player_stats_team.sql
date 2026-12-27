-- Source: GamePlayerStatsTeam
CREATE TABLE "cfbd"."game_player_stats_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "home_away" TEXT NOT NULL,
  "points" INTEGER,
  CONSTRAINT "ck_game_player_stats_team_home_away_enum" CHECK ("home_away" IN ('home', 'away'))
);

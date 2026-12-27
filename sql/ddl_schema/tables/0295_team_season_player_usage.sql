-- Source: TeamSeasonPlayerUsage
CREATE TABLE "cfbd"."team_season_player_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT,
  "position" TEXT,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

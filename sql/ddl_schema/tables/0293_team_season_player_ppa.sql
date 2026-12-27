-- Source: TeamSeasonPlayerPpa
CREATE TABLE "cfbd"."team_season_player_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT,
  "position" TEXT,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "average_ppa_ref_id" BIGINT NOT NULL,
  "total_ppa_ref_id" BIGINT NOT NULL
);

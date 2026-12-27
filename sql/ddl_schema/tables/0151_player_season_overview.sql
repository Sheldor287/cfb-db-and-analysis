-- Source: PlayerSeasonOverview
CREATE TABLE "cfbd"."player_season_overview" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "games" INTEGER NOT NULL,
  "ppa_ref_id" BIGINT
);

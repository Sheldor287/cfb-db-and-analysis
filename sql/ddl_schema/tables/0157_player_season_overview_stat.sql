-- Source: PlayerSeasonOverviewStat
CREATE TABLE "cfbd"."player_season_overview_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL,
  "value" TEXT NOT NULL
);

-- Source: PlayerPPAChartItem
CREATE TABLE "cfbd"."player_ppachart_item" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "play_number" INTEGER NOT NULL,
  "avg_ppa" DOUBLE PRECISION NOT NULL
);

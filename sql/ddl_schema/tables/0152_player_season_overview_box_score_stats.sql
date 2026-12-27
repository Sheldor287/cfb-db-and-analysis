-- Source: PlayerSeasonOverview.boxScoreStats
CREATE TABLE "cfbd"."player_season_overview_box_score_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

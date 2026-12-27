-- Normalized array: player_season_overview_box_score_stats.categories
CREATE TABLE "cfbd"."link_player_season_overview_box_score_stats_categories" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_player_season_overview_box_score_stats_categor_5eb96e4b" PRIMARY KEY ("parent_row_id", "collection_position")
);

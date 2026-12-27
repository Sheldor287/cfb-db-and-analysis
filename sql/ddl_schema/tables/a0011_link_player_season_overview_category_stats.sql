-- Normalized array: player_season_overview_category.stats
CREATE TABLE "cfbd"."link_player_season_overview_category_stats" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_player_season_overview_category_stats_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_player_stats_team.categories
CREATE TABLE "cfbd"."link_game_player_stats_team_categories" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_player_stats_team_categories_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

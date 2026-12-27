-- Normalized array: game_player_stat_categories.types
CREATE TABLE "cfbd"."link_game_player_stat_categories_types" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_player_stat_categories_types_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

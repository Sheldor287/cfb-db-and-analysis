-- Normalized array: player_search_result.teamStints
CREATE TABLE "cfbd"."link_player_search_result_team_stints" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_player_search_result_team_stints_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

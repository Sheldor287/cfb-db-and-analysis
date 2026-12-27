-- Normalized array: matchup.games
CREATE TABLE "cfbd"."link_matchup_games" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_matchup_games_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

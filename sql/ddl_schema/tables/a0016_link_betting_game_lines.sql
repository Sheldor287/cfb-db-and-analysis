-- Normalized array: betting_game.lines
CREATE TABLE "cfbd"."link_betting_game_lines" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_betting_game_lines_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

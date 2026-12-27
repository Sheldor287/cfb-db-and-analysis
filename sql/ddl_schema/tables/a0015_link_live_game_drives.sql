-- Normalized array: live_game.drives
CREATE TABLE "cfbd"."link_live_game_drives" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_live_game_drives_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

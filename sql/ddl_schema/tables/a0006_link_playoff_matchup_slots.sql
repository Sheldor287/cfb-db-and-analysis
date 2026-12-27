-- Normalized array: playoff_matchup.slots
CREATE TABLE "cfbd"."link_playoff_matchup_slots" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_playoff_matchup_slots_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: playoff_round_record.matchups
CREATE TABLE "cfbd"."link_playoff_round_record_matchups" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_playoff_round_record_matchups_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

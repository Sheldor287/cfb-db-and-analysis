-- Normalized array: cfp_playoff.participants
CREATE TABLE "cfbd"."link_cfp_playoff_participants" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_cfp_playoff_participants_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

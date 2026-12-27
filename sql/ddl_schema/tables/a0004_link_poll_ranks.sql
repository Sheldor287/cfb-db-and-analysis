-- Normalized array: poll.ranks
CREATE TABLE "cfbd"."link_poll_ranks" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_poll_ranks_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: poll_week.polls
CREATE TABLE "cfbd"."link_poll_week_polls" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_poll_week_polls_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

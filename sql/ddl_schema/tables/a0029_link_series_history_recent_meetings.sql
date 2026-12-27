-- Normalized array: series_history.recentMeetings
CREATE TABLE "cfbd"."link_series_history_recent_meetings" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_series_history_recent_meetings_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

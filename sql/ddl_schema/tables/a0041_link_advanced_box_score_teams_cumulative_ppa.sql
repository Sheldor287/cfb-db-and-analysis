-- Normalized array: advanced_box_score_teams.cumulativePpa
CREATE TABLE "cfbd"."link_advanced_box_score_teams_cumulative_ppa" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_cumulative_ppa_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

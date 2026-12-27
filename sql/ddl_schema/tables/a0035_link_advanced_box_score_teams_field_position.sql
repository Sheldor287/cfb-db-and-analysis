-- Normalized array: advanced_box_score_teams.fieldPosition
CREATE TABLE "cfbd"."link_advanced_box_score_teams_field_position" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_field_position_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

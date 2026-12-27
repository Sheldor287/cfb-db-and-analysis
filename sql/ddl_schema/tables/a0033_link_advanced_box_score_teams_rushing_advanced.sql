-- Normalized array: advanced_box_score_teams.rushingAdvanced
CREATE TABLE "cfbd"."link_advanced_box_score_teams_rushing_advanced" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_rushing_advanced_pare_08d73101" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.scoringOpportunities
CREATE TABLE "cfbd"."link_advanced_box_score_teams_scoring_opportunities" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_scoring_opportunities_2199060e" PRIMARY KEY ("parent_row_id", "collection_position")
);

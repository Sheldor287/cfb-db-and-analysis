-- Source: AdvancedBoxScore.teams
CREATE TABLE "cfbd"."advanced_box_score_teams" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedBoxScore.players
CREATE TABLE "cfbd"."advanced_box_score_players" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

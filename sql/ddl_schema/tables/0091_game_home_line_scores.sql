-- Source: Game.homeLineScores[]
CREATE TABLE "cfbd"."game_home_line_scores" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_game_home_line_scores_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

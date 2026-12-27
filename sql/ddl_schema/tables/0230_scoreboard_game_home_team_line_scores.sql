-- Source: ScoreboardGame.homeTeam.lineScores[]
CREATE TABLE "cfbd"."scoreboard_game_home_team_line_scores" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_scoreboard_game_home_team_line_scores_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

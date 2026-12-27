-- Source: AdvancedBoxScore.gameInfo
CREATE TABLE "cfbd"."advanced_box_score_game_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "excitement" DOUBLE PRECISION NOT NULL,
  "home_winner" BOOLEAN NOT NULL,
  "away_win_prob" DOUBLE PRECISION NOT NULL,
  "away_points" INTEGER NOT NULL,
  "away_team" TEXT NOT NULL,
  "home_win_prob" DOUBLE PRECISION NOT NULL,
  "home_points" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

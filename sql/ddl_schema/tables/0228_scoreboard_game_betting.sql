-- Source: ScoreboardGame.betting
CREATE TABLE "cfbd"."scoreboard_game_betting" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "away_moneyline" DOUBLE PRECISION,
  "home_moneyline" DOUBLE PRECISION,
  "over_under" DOUBLE PRECISION,
  "spread" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

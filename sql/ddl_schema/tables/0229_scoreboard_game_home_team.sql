-- Source: ScoreboardGame.homeTeam
CREATE TABLE "cfbd"."scoreboard_game_home_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "win_probability" DOUBLE PRECISION,
  "points" INTEGER,
  "classification" TEXT,
  "conference" TEXT,
  "name" TEXT NOT NULL,
  "id" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  CONSTRAINT "ck_scoreboard_game_home_team_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

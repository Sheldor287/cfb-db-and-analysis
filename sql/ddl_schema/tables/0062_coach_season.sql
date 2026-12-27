-- Source: CoachSeason
CREATE TABLE "cfbd"."coach_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT,
  "year" INTEGER NOT NULL,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "win_percentage" DOUBLE PRECISION,
  "preseason_rank" INTEGER,
  "postseason_rank" INTEGER,
  "srs" DOUBLE PRECISION,
  "sp_overall" DOUBLE PRECISION,
  "sp_offense" DOUBLE PRECISION,
  "sp_defense" DOUBLE PRECISION
);

-- Source: Matchup
CREATE TABLE "cfbd"."matchup" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team1" TEXT NOT NULL,
  "team2" TEXT NOT NULL,
  "start_year" INTEGER,
  "end_year" INTEGER,
  "team1_wins" INTEGER NOT NULL,
  "team2_wins" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL
);

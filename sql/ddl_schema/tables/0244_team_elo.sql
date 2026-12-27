-- Source: TeamElo
CREATE TABLE "cfbd"."team_elo" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "elo" INTEGER
);

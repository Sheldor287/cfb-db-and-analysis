-- Source: TeamSRS
CREATE TABLE "cfbd"."team_srs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "division" TEXT,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER
);

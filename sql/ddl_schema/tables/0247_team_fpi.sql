-- Source: TeamFPI
CREATE TABLE "cfbd"."team_fpi" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "fpi" DOUBLE PRECISION
);

-- Source: TeamTalent
CREATE TABLE "cfbd"."team_talent" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "talent" DOUBLE PRECISION NOT NULL
);

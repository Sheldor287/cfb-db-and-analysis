-- Source: TeamRecruitingRanking
CREATE TABLE "cfbd"."team_recruiting_ranking" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "rank" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "points" DOUBLE PRECISION NOT NULL
);

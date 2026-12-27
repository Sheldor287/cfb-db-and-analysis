-- Source: TeamScoringOpportunities
CREATE TABLE "cfbd"."team_scoring_opportunities" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "opportunities" INTEGER NOT NULL,
  "points" INTEGER NOT NULL,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL
);

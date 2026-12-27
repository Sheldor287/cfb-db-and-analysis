-- Source: AdjustedTeamMetrics
CREATE TABLE "cfbd"."adjusted_team_metrics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "explosiveness_allowed" DOUBLE PRECISION NOT NULL
);

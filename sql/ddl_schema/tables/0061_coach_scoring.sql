-- Source: CoachScoring
CREATE TABLE "cfbd"."coach_scoring" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "points_for" INTEGER NOT NULL,
  "points_against" INTEGER NOT NULL,
  "average_point_differential" DOUBLE PRECISION
);

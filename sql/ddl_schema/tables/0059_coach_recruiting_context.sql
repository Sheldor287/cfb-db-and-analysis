-- Source: CoachRecruitingContext
CREATE TABLE "cfbd"."coach_recruiting_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rank" INTEGER,
  "points" DOUBLE PRECISION,
  "talent" DOUBLE PRECISION
);

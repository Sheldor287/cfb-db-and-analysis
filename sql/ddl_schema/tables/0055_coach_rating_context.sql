-- Source: CoachRatingContext
CREATE TABLE "cfbd"."coach_rating_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "sp_special_teams" DOUBLE PRECISION,
  "strength_of_schedule" DOUBLE PRECISION,
  "second_order_wins" DOUBLE PRECISION,
  "fpi" DOUBLE PRECISION
);

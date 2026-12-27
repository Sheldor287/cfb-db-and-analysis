-- Source: CoachRatingContext.yearOverYear
CREATE TABLE "cfbd"."coach_rating_context_year_over_year" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "sp_overall" DOUBLE PRECISION,
  "srs" DOUBLE PRECISION,
  "wins" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

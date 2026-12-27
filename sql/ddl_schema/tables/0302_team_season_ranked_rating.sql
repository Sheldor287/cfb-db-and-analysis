-- Source: TeamSeasonRankedRating
CREATE TABLE "cfbd"."team_season_ranked_rating" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rating" DOUBLE PRECISION,
  "rank" INTEGER
);

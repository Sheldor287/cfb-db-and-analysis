-- Source: TeamStatRank
CREATE TABLE "cfbd"."team_stat_rank" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rank" DOUBLE PRECISION NOT NULL,
  "population" DOUBLE PRECISION NOT NULL,
  "tied" BOOLEAN NOT NULL,
  "percentile" DOUBLE PRECISION NOT NULL
);

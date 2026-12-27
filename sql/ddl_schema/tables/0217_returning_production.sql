-- Source: ReturningProduction
CREATE TABLE "cfbd"."returning_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "total_passing_ppa" DOUBLE PRECISION NOT NULL,
  "total_receiving_ppa" DOUBLE PRECISION NOT NULL,
  "total_rushing_ppa" DOUBLE PRECISION NOT NULL,
  "percent_ppa" DOUBLE PRECISION NOT NULL,
  "percent_passing_ppa" DOUBLE PRECISION NOT NULL,
  "percent_receiving_ppa" DOUBLE PRECISION NOT NULL,
  "percent_rushing_ppa" DOUBLE PRECISION NOT NULL,
  "usage" DOUBLE PRECISION NOT NULL,
  "passing_usage" DOUBLE PRECISION NOT NULL,
  "receiving_usage" DOUBLE PRECISION NOT NULL,
  "rushing_usage" DOUBLE PRECISION NOT NULL
);

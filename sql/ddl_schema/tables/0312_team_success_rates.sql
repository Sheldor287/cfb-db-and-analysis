-- Source: TeamSuccessRates
CREATE TABLE "cfbd"."team_success_rates" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "standard_downs_ref_id" BIGINT NOT NULL,
  "passing_downs_ref_id" BIGINT NOT NULL
);

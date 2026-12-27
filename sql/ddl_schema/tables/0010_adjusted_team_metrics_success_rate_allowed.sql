-- Source: AdjustedTeamMetrics.successRateAllowed
CREATE TABLE "cfbd"."adjusted_team_metrics_success_rate_allowed" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION NOT NULL,
  "standard_downs" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

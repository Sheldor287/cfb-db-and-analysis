-- Source: PreviewAdjustedTeamMetrics
CREATE TABLE "cfbd"."preview_adjusted_team_metrics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "is_previous_season" BOOLEAN NOT NULL,
  "metrics_ref_id" BIGINT NOT NULL
);

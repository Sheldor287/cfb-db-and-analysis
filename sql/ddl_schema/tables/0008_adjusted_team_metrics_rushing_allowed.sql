-- Source: AdjustedTeamMetrics.rushingAllowed
CREATE TABLE "cfbd"."adjusted_team_metrics_rushing_allowed" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "highlight_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

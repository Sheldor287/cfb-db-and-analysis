-- Source: AdjustedPreviewTeam
CREATE TABLE "cfbd"."adjusted_preview_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "team_metrics_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL,
  "kicking_ref_id" BIGINT NOT NULL
);

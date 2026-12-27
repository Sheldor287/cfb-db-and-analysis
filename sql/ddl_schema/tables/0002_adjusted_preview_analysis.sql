-- Source: AdjustedPreviewAnalysis
CREATE TABLE "cfbd"."adjusted_preview_analysis" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "home_ref_id" BIGINT NOT NULL,
  "away_ref_id" BIGINT NOT NULL
);

-- Source: FreePreviewAnalysis
CREATE TABLE "cfbd"."free_preview_analysis" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "broadcasts_ref_id" BIGINT NOT NULL,
  "odds_ref_id" BIGINT NOT NULL,
  "home_ref_id" BIGINT NOT NULL,
  "away_ref_id" BIGINT NOT NULL,
  "series_ref_id" BIGINT NOT NULL
);

-- Source: PreviewSection_PreviewTeamStatistics_
CREATE TABLE "cfbd"."preview_section_preview_team_statistics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  "data_ref_id" BIGINT,
  CONSTRAINT "ck_preview_section_preview_team_statistics_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_team_statistics_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

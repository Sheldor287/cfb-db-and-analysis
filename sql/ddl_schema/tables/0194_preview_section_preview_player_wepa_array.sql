-- Source: PreviewSection_PreviewPlayerWepa-Array_
CREATE TABLE "cfbd"."preview_section_preview_player_wepa_array" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_preview_player_wepa_array_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_player_wepa_array_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

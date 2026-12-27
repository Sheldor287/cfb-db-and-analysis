-- Source: AdjustedGamePreview
CREATE TABLE "cfbd"."adjusted_game_preview" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "game_ref_id" BIGINT NOT NULL,
  "availability" TEXT NOT NULL,
  "reason" TEXT,
  "analysis_ref_id" BIGINT,
  CONSTRAINT "ck_adjusted_game_preview_availability_enum" CHECK ("availability" IN ('pregame', 'metadata_only')),
  CONSTRAINT "ck_adjusted_game_preview_reason_enum" CHECK ("reason" IN ('game_started', 'game_completed', 'kickoff_reached', 'kickoff_unknown', NULL))
);

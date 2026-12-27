-- Source: PlayerSourceAvailability
CREATE TABLE "cfbd"."player_source_availability" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_player_source_availability_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_player_source_availability_reason_enum" CHECK ("reason" IN ('no_data', 'source_error', 'invalid_data', NULL))
);

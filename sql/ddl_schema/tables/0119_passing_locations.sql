-- Source: PassingLocations
CREATE TABLE "cfbd"."passing_locations" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "short_left_ref_id" BIGINT NOT NULL,
  "short_middle_ref_id" BIGINT NOT NULL,
  "short_right_ref_id" BIGINT NOT NULL,
  "deep_left_ref_id" BIGINT NOT NULL,
  "deep_middle_ref_id" BIGINT NOT NULL,
  "deep_right_ref_id" BIGINT NOT NULL,
  "unknown_ref_id" BIGINT NOT NULL
);

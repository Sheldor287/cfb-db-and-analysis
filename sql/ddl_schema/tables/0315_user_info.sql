-- Source: UserInfo
CREATE TABLE "cfbd"."user_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "patron_level" DOUBLE PRECISION NOT NULL,
  "tier_name" TEXT NOT NULL,
  "monthly_limit" DOUBLE PRECISION,
  "remaining_calls" DOUBLE PRECISION,
  "used_calls" DOUBLE PRECISION,
  "reset_at" TEXT NOT NULL,
  "shared_pool" BOOLEAN NOT NULL,
  "features_ref_id" BIGINT NOT NULL
);

-- Source: UserUsage
CREATE TABLE "cfbd"."user_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "window_ref_id" BIGINT NOT NULL,
  "api" TEXT NOT NULL,
  "totals_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_user_usage_api_enum" CHECK ("api" IN ('all', 'cfb', 'cbb'))
);

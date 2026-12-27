-- Source: UserUsageRecentRequest
CREATE TABLE "cfbd"."user_usage_recent_request" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "api" TEXT NOT NULL,
  "endpoint" TEXT NOT NULL,
  "requested_at" TEXT NOT NULL,
  CONSTRAINT "ck_user_usage_recent_request_api_enum" CHECK ("api" IN ('all', 'cfb', 'cbb'))
);

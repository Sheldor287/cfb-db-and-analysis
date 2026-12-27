-- Source: UserUsageEndpoint
CREATE TABLE "cfbd"."user_usage_endpoint" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "api" TEXT NOT NULL,
  "endpoint" TEXT NOT NULL,
  "requests" DOUBLE PRECISION NOT NULL,
  "last_used_at" TEXT NOT NULL,
  CONSTRAINT "ck_user_usage_endpoint_api_enum" CHECK ("api" IN ('all', 'cfb', 'cbb'))
);

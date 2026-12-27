-- Source: UserUsageTotals
CREATE TABLE "cfbd"."user_usage_totals" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "requests" DOUBLE PRECISION NOT NULL,
  "cfb_requests" DOUBLE PRECISION NOT NULL,
  "cbb_requests" DOUBLE PRECISION NOT NULL,
  "unique_endpoints" DOUBLE PRECISION NOT NULL
);

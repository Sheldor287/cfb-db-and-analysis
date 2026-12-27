-- Source: UserUsageWindow
CREATE TABLE "cfbd"."user_usage_window" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "start" TEXT NOT NULL,
  "end" TEXT NOT NULL
);

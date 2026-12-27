-- Source: RecentResult.opponent
CREATE TABLE "cfbd"."recent_result_opponent" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL,
  "id" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

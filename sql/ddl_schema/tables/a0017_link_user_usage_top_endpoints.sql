-- Normalized array: user_usage.topEndpoints
CREATE TABLE "cfbd"."link_user_usage_top_endpoints" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_user_usage_top_endpoints_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

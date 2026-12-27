-- Normalized array: coach.seasons
CREATE TABLE "cfbd"."link_coach_seasons" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_coach_seasons_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

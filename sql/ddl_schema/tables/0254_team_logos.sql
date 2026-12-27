-- Source: Team.logos[]
CREATE TABLE "cfbd"."team_logos" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_team_logos_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

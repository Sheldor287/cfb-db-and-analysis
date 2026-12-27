-- Source: Team.alternateNames[]
CREATE TABLE "cfbd"."team_alternate_names" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_team_alternate_names_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

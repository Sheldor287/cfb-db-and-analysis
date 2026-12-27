-- Source: RosterPlayer.recruitIds[]
CREATE TABLE "cfbd"."roster_player_recruit_ids" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_roster_player_recruit_ids_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

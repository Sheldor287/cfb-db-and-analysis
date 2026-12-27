-- Source: PlayoffMatchupSlot
CREATE TABLE "cfbd"."playoff_matchup_slot" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "seed" INTEGER,
  "participant_ref_id" BIGINT,
  "source_ref_id" BIGINT
);

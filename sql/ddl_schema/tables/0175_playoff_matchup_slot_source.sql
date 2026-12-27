-- Source: PlayoffMatchupSlotSource
CREATE TABLE "cfbd"."playoff_matchup_slot_source" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "matchup_id" INTEGER NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "outcome" TEXT NOT NULL,
  CONSTRAINT "ck_playoff_matchup_slot_source_outcome_enum" CHECK ("outcome" IN ('winner'))
);

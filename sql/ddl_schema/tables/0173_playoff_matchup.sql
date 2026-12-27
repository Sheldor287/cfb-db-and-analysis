-- Source: PlayoffMatchup
CREATE TABLE "cfbd"."playoff_matchup" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "round" TEXT NOT NULL,
  "round_name" TEXT NOT NULL,
  "round_order" INTEGER NOT NULL,
  "matchup_order" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ,
  "bowl_name" TEXT,
  "game_ref_id" BIGINT,
  "advances_to_ref_id" BIGINT,
  CONSTRAINT "ck_playoff_matchup_round_enum" CHECK ("round" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

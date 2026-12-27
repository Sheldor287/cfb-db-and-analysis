-- Source: PlayoffParticipant
CREATE TABLE "cfbd"."playoff_participant" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_ref_id" BIGINT NOT NULL,
  "committee_rank" INTEGER,
  "seed" INTEGER NOT NULL,
  "bid_type" TEXT NOT NULL,
  "qualification_reason" TEXT,
  "conference_champion" BOOLEAN NOT NULL,
  "qualifying_conference" TEXT,
  "first_round_bye" BOOLEAN NOT NULL,
  "outcome" TEXT NOT NULL,
  "eliminated_round" TEXT,
  CONSTRAINT "ck_playoff_participant_bid_type_enum" CHECK ("bid_type" IN ('automatic', 'at_large')),
  CONSTRAINT "ck_playoff_participant_outcome_enum" CHECK ("outcome" IN ('active', 'eliminated', 'champion')),
  CONSTRAINT "ck_playoff_participant_eliminated_round_enum" CHECK ("eliminated_round" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

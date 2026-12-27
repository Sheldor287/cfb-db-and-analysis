-- Source: CoachDraftContext
CREATE TABLE "cfbd"."coach_draft_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "total_picks" INTEGER NOT NULL,
  "first_round_picks" INTEGER NOT NULL
);

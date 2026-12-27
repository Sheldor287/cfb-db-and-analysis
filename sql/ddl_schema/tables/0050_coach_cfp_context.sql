-- Source: CoachCfpContext
CREATE TABLE "cfbd"."coach_cfp_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "appeared" BOOLEAN NOT NULL,
  "seed" INTEGER,
  "outcome" TEXT,
  CONSTRAINT "ck_coach_cfp_context_outcome_enum" CHECK ("outcome" IN ('active', 'eliminated', 'champion'))
);

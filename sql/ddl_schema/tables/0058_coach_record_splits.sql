-- Source: CoachRecordSplits
CREATE TABLE "cfbd"."coach_record_splits" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "conference_ref_id" BIGINT NOT NULL,
  "postseason_ref_id" BIGINT NOT NULL,
  "home_ref_id" BIGINT NOT NULL,
  "away_ref_id" BIGINT NOT NULL,
  "neutral_ref_id" BIGINT NOT NULL
);

-- Source: TeamConferenceAffiliation
CREATE TABLE "cfbd"."team_conference_affiliation" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference_id" INTEGER NOT NULL,
  "conference" TEXT NOT NULL,
  "conference_abbreviation" TEXT,
  "classification" TEXT,
  "conference_division" TEXT,
  "start_year" INTEGER NOT NULL,
  "end_year" INTEGER,
  CONSTRAINT "ck_team_conference_affiliation_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

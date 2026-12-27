-- Source: TeamConferenceChange
CREATE TABLE "cfbd"."team_conference_change" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "from_conference_id" INTEGER NOT NULL,
  "from_conference" TEXT NOT NULL,
  "from_conference_abbreviation" TEXT,
  "from_classification" TEXT,
  "to_conference_id" INTEGER NOT NULL,
  "to_conference" TEXT NOT NULL,
  "to_conference_abbreviation" TEXT,
  "to_classification" TEXT,
  "effective_year" INTEGER NOT NULL,
  CONSTRAINT "ck_team_conference_change_from_classification_enum" CHECK ("from_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii')),
  CONSTRAINT "ck_team_conference_change_to_classification_enum" CHECK ("to_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

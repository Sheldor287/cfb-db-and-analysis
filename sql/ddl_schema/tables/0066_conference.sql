-- Source: Conference
CREATE TABLE "cfbd"."conference" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "short_name" TEXT,
  "abbreviation" TEXT,
  "classification" TEXT,
  "member_count" INTEGER NOT NULL,
  CONSTRAINT "ck_conference_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

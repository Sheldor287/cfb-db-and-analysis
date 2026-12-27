-- Source: PreviewTeamIdentity
CREATE TABLE "cfbd"."preview_team_identity" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "conference" TEXT,
  "conference_abbreviation" TEXT,
  "classification" TEXT,
  "points" INTEGER,
  CONSTRAINT "ck_preview_team_identity_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

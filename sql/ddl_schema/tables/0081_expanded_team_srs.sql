-- Source: ExpandedTeamSRS
CREATE TABLE "cfbd"."expanded_team_srs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "division" TEXT,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER,
  "classification" TEXT NOT NULL,
  CONSTRAINT "ck_expanded_team_srs_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

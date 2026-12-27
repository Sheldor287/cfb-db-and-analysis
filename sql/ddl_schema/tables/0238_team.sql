-- Source: Team
CREATE TABLE "cfbd"."team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "mascot" TEXT,
  "abbreviation" TEXT,
  "conference" TEXT,
  "division" TEXT,
  "classification" TEXT,
  "color" TEXT,
  "alternate_color" TEXT,
  "twitter" TEXT,
  "location_ref_id" BIGINT
);

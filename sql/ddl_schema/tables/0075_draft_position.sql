-- Source: DraftPosition
CREATE TABLE "cfbd"."draft_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL,
  "abbreviation" TEXT NOT NULL
);

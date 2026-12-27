-- Source: PlayType
CREATE TABLE "cfbd"."play_type" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "text" TEXT NOT NULL,
  "abbreviation" TEXT
);

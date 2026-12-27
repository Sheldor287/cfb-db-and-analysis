-- Source: PreviewVenue
CREATE TABLE "cfbd"."preview_venue" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "name" TEXT,
  "city" TEXT,
  "state" TEXT
);

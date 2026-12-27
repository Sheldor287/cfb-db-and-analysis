-- Source: Venue
CREATE TABLE "cfbd"."venue" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER,
  "name" TEXT,
  "city" TEXT,
  "state" TEXT,
  "zip" TEXT,
  "country_code" TEXT,
  "timezone" TEXT,
  "latitude" DOUBLE PRECISION,
  "longitude" DOUBLE PRECISION,
  "elevation" TEXT,
  "capacity" INTEGER,
  "construction_year" INTEGER,
  "grass" BOOLEAN,
  "dome" BOOLEAN
);

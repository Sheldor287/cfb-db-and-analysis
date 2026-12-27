-- Source: RosterPlayer
CREATE TABLE "cfbd"."roster_player" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "height" DOUBLE PRECISION,
  "weight" INTEGER,
  "jersey" INTEGER,
  "year" INTEGER NOT NULL,
  "position" TEXT,
  "home_city" TEXT,
  "home_state" TEXT,
  "home_country" TEXT,
  "home_latitude" DOUBLE PRECISION,
  "home_longitude" DOUBLE PRECISION,
  "home_county_fips" TEXT
);

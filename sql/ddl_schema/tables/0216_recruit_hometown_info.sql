-- Source: Recruit.hometownInfo
CREATE TABLE "cfbd"."recruit_hometown_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "fips_code" TEXT,
  "longitude" DOUBLE PRECISION,
  "latitude" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

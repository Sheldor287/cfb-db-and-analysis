-- Source: DraftPick.hometownInfo
CREATE TABLE "cfbd"."draft_pick_hometown_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "county_fips" TEXT,
  "longitude" TEXT,
  "latitude" TEXT,
  "country" TEXT,
  "state" TEXT,
  "city" TEXT,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: CfpPlayoffNotFound
CREATE TABLE "cfbd"."cfp_playoff_not_found" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "message" TEXT NOT NULL,
  CONSTRAINT "ck_cfp_playoff_not_found_message_enum" CHECK ("message" IN ('CFP playoff not found'))
);

-- Source: CoachNotFound
CREATE TABLE "cfbd"."coach_not_found" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "message" TEXT NOT NULL,
  CONSTRAINT "ck_coach_not_found_message_enum" CHECK ("message" IN ('Coach not found'))
);

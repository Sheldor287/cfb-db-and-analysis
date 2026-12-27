-- Source: PlayoffRoundRecord
CREATE TABLE "cfbd"."playoff_round_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "code" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "order" INTEGER NOT NULL,
  CONSTRAINT "ck_playoff_round_record_code_enum" CHECK ("code" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

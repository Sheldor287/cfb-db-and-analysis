-- Source: PlayerTransfer
CREATE TABLE "cfbd"."player_transfer" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "origin" TEXT NOT NULL,
  "destination" TEXT,
  "transfer_date" TIMESTAMPTZ,
  "rating" DOUBLE PRECISION,
  "stars" INTEGER,
  "eligibility" TEXT,
  CONSTRAINT "ck_player_transfer_eligibility_enum" CHECK ("eligibility" IN ('Withdrawn', 'TBD', 'PendingAppeal', 'SittingOne', 'Immediate'))
);

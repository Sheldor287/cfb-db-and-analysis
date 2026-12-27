-- Source: PlayoffAdvancement
CREATE TABLE "cfbd"."playoff_advancement" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "matchup_id" INTEGER NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "position" INTEGER NOT NULL
);

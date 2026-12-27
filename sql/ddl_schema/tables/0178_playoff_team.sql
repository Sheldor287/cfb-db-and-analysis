-- Source: PlayoffTeam
CREATE TABLE "cfbd"."playoff_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT
);

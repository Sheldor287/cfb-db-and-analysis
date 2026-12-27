-- Source: derived:DraftPick+DraftTeam
CREATE TABLE "cfbd"."nfl_team" (
  "nfl_team_id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "location" TEXT NOT NULL,
  "nickname" TEXT,
  "display_name" TEXT,
  "logo" TEXT,
  CONSTRAINT "pk_nfl_team_nfl_team_id" PRIMARY KEY ("nfl_team_id")
);

-- Source: CoachSeasonTeamReference
CREATE TABLE "cfbd"."coach_season_team_reference" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT
);

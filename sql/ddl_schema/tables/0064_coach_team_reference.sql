-- Source: CoachTeamReference
CREATE TABLE "cfbd"."coach_team_reference" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL
);

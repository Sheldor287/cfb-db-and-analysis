-- Source: PlayerSearchTeamStint
CREATE TABLE "cfbd"."player_search_team_stint" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "start_year" INTEGER,
  "end_year" INTEGER
);

-- Source: SeriesHistory
CREATE TABLE "cfbd"."series_history" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "home_team_id" INTEGER NOT NULL,
  "away_team_id" INTEGER NOT NULL,
  "meetings" INTEGER NOT NULL,
  "known_results" INTEGER NOT NULL,
  "unknown_results" INTEGER NOT NULL,
  "home_wins" INTEGER NOT NULL,
  "away_wins" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "first_season" INTEGER,
  "last_season" INTEGER,
  "latest_meeting_ref_id" BIGINT
);

-- Source: SeriesMeeting
CREATE TABLE "cfbd"."series_meeting" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "home_team_id" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "away_team_id" INTEGER NOT NULL,
  "away_team" TEXT NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "venue_ref_id" BIGINT,
  "home_points" INTEGER,
  "away_points" INTEGER,
  "winner_team_id" INTEGER,
  "result" TEXT NOT NULL,
  CONSTRAINT "ck_series_meeting_result_enum" CHECK ("result" IN ('win', 'tie', 'unknown'))
);

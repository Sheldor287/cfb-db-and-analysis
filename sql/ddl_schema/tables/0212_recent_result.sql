-- Source: RecentResult
CREATE TABLE "cfbd"."recent_result" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "home_away" TEXT NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "venue_ref_id" BIGINT,
  "team_points" INTEGER,
  "opponent_points" INTEGER,
  "result" TEXT NOT NULL,
  CONSTRAINT "ck_recent_result_home_away_enum" CHECK ("home_away" IN ('home', 'away')),
  CONSTRAINT "ck_recent_result_result_enum" CHECK ("result" IN ('win', 'loss', 'tie', 'unknown'))
);

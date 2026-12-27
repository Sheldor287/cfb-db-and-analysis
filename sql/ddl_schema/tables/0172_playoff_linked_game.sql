-- Source: PlayoffLinkedGame
CREATE TABLE "cfbd"."playoff_linked_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "completed" BOOLEAN NOT NULL,
  "home_team_ref_id" BIGINT NOT NULL,
  "home_points" INTEGER,
  "away_team_ref_id" BIGINT NOT NULL,
  "away_points" INTEGER,
  "venue_id" INTEGER,
  "venue" TEXT
);

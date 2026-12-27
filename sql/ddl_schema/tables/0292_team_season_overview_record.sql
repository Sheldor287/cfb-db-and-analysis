-- Source: TeamSeasonOverview.record
CREATE TABLE "cfbd"."team_season_overview_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "ties" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "games" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

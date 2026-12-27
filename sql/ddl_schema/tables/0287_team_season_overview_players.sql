-- Source: TeamSeasonOverview.players
CREATE TABLE "cfbd"."team_season_overview_players" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

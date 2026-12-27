-- Source: PreviewSection_TeamSeasonOverview-at-record_.data
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_record_data" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "ties" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "games" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

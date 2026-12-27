-- Source: PreviewSection_TeamSeasonOverview-at-ratings_.data.fpi
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

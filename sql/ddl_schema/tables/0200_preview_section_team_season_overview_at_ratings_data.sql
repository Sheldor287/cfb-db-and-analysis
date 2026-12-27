-- Source: PreviewSection_TeamSeasonOverview-at-ratings_.data
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "srs_ref_id" BIGINT,
  "elo" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

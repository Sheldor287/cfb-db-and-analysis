-- Source: TeamSeasonOverview.ratings
CREATE TABLE "cfbd"."team_season_overview_ratings" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "srs_ref_id" BIGINT,
  "elo" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonOverview.ratings.fpi
CREATE TABLE "cfbd"."team_season_overview_ratings_fpi" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

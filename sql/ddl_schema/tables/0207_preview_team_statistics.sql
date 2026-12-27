-- Source: PreviewTeamStatistics
CREATE TABLE "cfbd"."preview_team_statistics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "stat_rankings_ref_id" BIGINT,
  "season" INTEGER NOT NULL,
  "is_previous_season" BOOLEAN NOT NULL,
  "advanced_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT,
  "rushing_ref_id" BIGINT
);

-- Normalized array: team_season_overview_players.usage
CREATE TABLE "cfbd"."link_team_season_overview_players_usage" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_team_season_overview_players_usage_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

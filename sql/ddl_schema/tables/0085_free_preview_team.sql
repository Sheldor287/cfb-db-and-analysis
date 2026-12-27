-- Source: FreePreviewTeam
CREATE TABLE "cfbd"."free_preview_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "record_ref_id" BIGINT NOT NULL,
  "ratings_ref_id" BIGINT NOT NULL,
  "statistics_ref_id" BIGINT NOT NULL,
  "key_players_ref_id" BIGINT NOT NULL,
  "recent_results_ref_id" BIGINT NOT NULL
);

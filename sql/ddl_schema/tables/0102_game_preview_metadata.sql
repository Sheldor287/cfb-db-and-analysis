-- Source: GamePreviewMetadata
CREATE TABLE "cfbd"."game_preview_metadata" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_date" TIMESTAMPTZ,
  "start_time_tbd" BOOLEAN,
  "status" TEXT NOT NULL,
  "status_checked_at" TIMESTAMPTZ NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "conference_game" BOOLEAN,
  "venue_ref_id" BIGINT,
  "home_team_ref_id" BIGINT NOT NULL,
  "away_team_ref_id" BIGINT NOT NULL,
  "playoff_ref_id" BIGINT,
  CONSTRAINT "ck_game_preview_metadata_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason', 'preseason')),
  CONSTRAINT "ck_game_preview_metadata_status_enum" CHECK ("status" IN ('scheduled', 'in_progress', 'completed'))
);

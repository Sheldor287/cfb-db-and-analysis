-- Source: GameMedia
CREATE TABLE "cfbd"."game_media" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_time" TIMESTAMPTZ NOT NULL,
  "is_start_time_tbd" BOOLEAN NOT NULL,
  "home_team" TEXT NOT NULL,
  "home_conference" TEXT,
  "away_team" TEXT NOT NULL,
  "away_conference" TEXT,
  "media_type" TEXT NOT NULL,
  "outlet" TEXT NOT NULL,
  CONSTRAINT "ck_game_media_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_game_media_media_type_enum" CHECK ("media_type" IN ('tv', 'radio', 'web', 'ppv', 'mobile'))
);

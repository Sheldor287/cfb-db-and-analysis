-- Source: GameHavocStats
CREATE TABLE "cfbd"."game_havoc_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "opponent_conference" TEXT,
  CONSTRAINT "ck_game_havoc_stats_season_type_enum" CHECK ("season_type" IN ('allstar', 'postseason', 'preseason', 'regular', 'spring_postseason', 'spring_regular'))
);

-- Source: AdvancedGameStat
CREATE TABLE "cfbd"."advanced_game_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  CONSTRAINT "ck_advanced_game_stat_season_type_enum" CHECK ("season_type" IN ('allstar', 'postseason', 'preseason', 'regular', 'spring_postseason', 'spring_regular'))
);

-- Source: PlayerPuntingGame
CREATE TABLE "cfbd"."player_punting_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "punting_ref_id" BIGINT,
  "returning_ref_id" BIGINT,
  CONSTRAINT "ck_player_punting_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: PlayerGameSuccessRate
CREATE TABLE "cfbd"."player_game_success_rate" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "game_id" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_player_game_success_rate_season_type_enum" CHECK ("season_type" IN ('allstar', 'postseason', 'preseason', 'regular', 'spring_postseason', 'spring_regular'))
);

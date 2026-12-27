-- Source: TeamPuntingGame
CREATE TABLE "cfbd"."team_punting_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "punting_ref_id" BIGINT NOT NULL,
  "returning_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_punting_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

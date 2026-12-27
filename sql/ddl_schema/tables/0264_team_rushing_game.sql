-- Source: TeamRushingGame
CREATE TABLE "cfbd"."team_rushing_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_rushing_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

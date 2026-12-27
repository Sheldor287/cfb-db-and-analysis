-- Source: GamePlayoff
CREATE TABLE "cfbd"."game_playoff" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "competition" TEXT NOT NULL,
  "format" TEXT NOT NULL,
  "round" TEXT NOT NULL,
  "round_name" TEXT NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "home_seed" INTEGER,
  "away_seed" INTEGER,
  "bowl_name" TEXT,
  CONSTRAINT "ck_game_playoff_competition_enum" CHECK ("competition" IN ('cfp')),
  CONSTRAINT "ck_game_playoff_round_enum" CHECK ("round" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

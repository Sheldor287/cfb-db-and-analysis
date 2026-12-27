-- Source: PlayerGameUsage
CREATE TABLE "cfbd"."player_game_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "total" DOUBLE PRECISION NOT NULL,
  "quarter1" DOUBLE PRECISION,
  "quarter2" DOUBLE PRECISION,
  "quarter3" DOUBLE PRECISION,
  "quarter4" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "position" TEXT NOT NULL
);

-- Source: GamePlayerStatPlayer
CREATE TABLE "cfbd"."game_player_stat_player" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "stat" TEXT NOT NULL
);

-- Source: PlayerStat
CREATE TABLE "cfbd"."player_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "category" TEXT NOT NULL,
  "stat_type" TEXT NOT NULL,
  "stat" TEXT NOT NULL
);

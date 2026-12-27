-- Source: PlayerUsage
CREATE TABLE "cfbd"."player_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

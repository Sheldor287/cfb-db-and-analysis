-- Source: PlayerPuntingSeason
CREATE TABLE "cfbd"."player_punting_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "punting_ref_id" BIGINT,
  "returning_ref_id" BIGINT
);

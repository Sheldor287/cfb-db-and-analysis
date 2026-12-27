-- Source: PlayerPPA
CREATE TABLE "cfbd"."player_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "average_ref_id" BIGINT NOT NULL,
  "cumulative_ref_id" BIGINT NOT NULL
);

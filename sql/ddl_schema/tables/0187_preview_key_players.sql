-- Source: PreviewKeyPlayers
CREATE TABLE "cfbd"."preview_key_players" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "ppa_ref_id" BIGINT NOT NULL,
  "usage_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL,
  "receiving_ref_id" BIGINT NOT NULL
);

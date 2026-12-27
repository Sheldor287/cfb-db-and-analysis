-- Source: PlayerRushingSeason.directions
CREATE TABLE "cfbd"."player_rushing_season_directions" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "unknown_ref_id" BIGINT NOT NULL,
  "right_ref_id" BIGINT NOT NULL,
  "middle_ref_id" BIGINT NOT NULL,
  "left_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

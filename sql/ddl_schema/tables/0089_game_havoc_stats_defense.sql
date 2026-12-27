-- Source: GameHavocStats.defense
CREATE TABLE "cfbd"."game_havoc_stats_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db_havoc_rate" DOUBLE PRECISION NOT NULL,
  "front_seven_havoc_rate" DOUBLE PRECISION NOT NULL,
  "havoc_rate" DOUBLE PRECISION NOT NULL,
  "db_havoc_events" DOUBLE PRECISION NOT NULL,
  "front_seven_havoc_events" DOUBLE PRECISION NOT NULL,
  "total_havoc_events" DOUBLE PRECISION NOT NULL,
  "total_plays" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

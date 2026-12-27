-- Source: RushingDirectionProduction
CREATE TABLE "cfbd"."rushing_direction_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "carries" INTEGER NOT NULL,
  "yards" INTEGER NOT NULL,
  "yards_per_carry" DOUBLE PRECISION NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_total" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL
);

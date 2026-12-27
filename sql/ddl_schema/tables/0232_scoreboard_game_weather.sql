-- Source: ScoreboardGame.weather
CREATE TABLE "cfbd"."scoreboard_game_weather" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "wind_direction" DOUBLE PRECISION,
  "wind_speed" DOUBLE PRECISION,
  "description" TEXT,
  "temperature" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

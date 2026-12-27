-- Source: PlayerSearchResult
CREATE TABLE "cfbd"."player_search_result" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "first_name" TEXT,
  "last_name" TEXT,
  "weight" INTEGER,
  "height" DOUBLE PRECISION,
  "jersey" INTEGER,
  "position" TEXT NOT NULL,
  "hometown" TEXT NOT NULL,
  "team_color" TEXT NOT NULL,
  "team_color_secondary" TEXT NOT NULL,
  "active_start_year" INTEGER,
  "active_end_year" INTEGER
);

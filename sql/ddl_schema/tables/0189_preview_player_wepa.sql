-- Source: PreviewPlayerWepa
CREATE TABLE "cfbd"."preview_player_wepa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "wepa" DOUBLE PRECISION NOT NULL,
  "plays" INTEGER
);

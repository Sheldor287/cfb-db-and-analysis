-- Source: PreviewKeyPlayer
CREATE TABLE "cfbd"."preview_key_player" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "athlete_id" TEXT NOT NULL,
  "name" TEXT,
  "position" TEXT,
  "usage" DOUBLE PRECISION,
  "average_ppa" DOUBLE PRECISION,
  "total_ppa" DOUBLE PRECISION
);

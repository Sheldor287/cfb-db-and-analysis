-- Source: TeamSP
CREATE TABLE "cfbd"."team_sp" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER,
  "second_order_wins" DOUBLE PRECISION,
  "sos" DOUBLE PRECISION
);

-- Source: TeamATS
CREATE TABLE "cfbd"."team_ats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "games" INTEGER NOT NULL,
  "ats_wins" INTEGER NOT NULL,
  "ats_losses" INTEGER NOT NULL,
  "ats_pushes" INTEGER NOT NULL,
  "avg_cover_margin" DOUBLE PRECISION
);

-- Source: TeamPuntingSeason
CREATE TABLE "cfbd"."team_punting_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "punting_ref_id" BIGINT NOT NULL,
  "returning_ref_id" BIGINT NOT NULL
);

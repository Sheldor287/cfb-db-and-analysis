-- Source: TeamPassingSeason
CREATE TABLE "cfbd"."team_passing_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL
);

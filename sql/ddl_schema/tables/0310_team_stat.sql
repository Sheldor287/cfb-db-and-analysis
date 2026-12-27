-- Source: TeamStat
CREATE TABLE "cfbd"."team_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "stat_name" TEXT NOT NULL,
  "stat_value" JSONB NOT NULL
);

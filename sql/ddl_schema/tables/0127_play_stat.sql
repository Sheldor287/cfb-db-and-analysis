-- Source: PlayStat
CREATE TABLE "cfbd"."play_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" DOUBLE PRECISION NOT NULL,
  "season" DOUBLE PRECISION NOT NULL,
  "week" DOUBLE PRECISION NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  "team_score" DOUBLE PRECISION NOT NULL,
  "opponent_score" DOUBLE PRECISION NOT NULL,
  "drive_id" TEXT NOT NULL,
  "play_id" TEXT NOT NULL,
  "period" DOUBLE PRECISION NOT NULL,
  "yards_to_goal" DOUBLE PRECISION NOT NULL,
  "down" DOUBLE PRECISION NOT NULL,
  "distance" DOUBLE PRECISION NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "stat_type" TEXT NOT NULL,
  "stat" DOUBLE PRECISION NOT NULL
);

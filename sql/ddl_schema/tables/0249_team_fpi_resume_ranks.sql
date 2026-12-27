-- Source: TeamFPI.resumeRanks
CREATE TABLE "cfbd"."team_fpi_resume_ranks" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_control" INTEGER,
  "remaining_strength_of_schedule" INTEGER,
  "strength_of_schedule" INTEGER,
  "average_win_probability" INTEGER,
  "fpi" INTEGER,
  "strength_of_record" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

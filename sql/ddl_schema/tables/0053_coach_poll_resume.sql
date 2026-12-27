-- Source: CoachPollResume
CREATE TABLE "cfbd"."coach_poll_resume" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "preseason_rank" INTEGER,
  "postseason_rank" INTEGER,
  "best_rank" INTEGER,
  "weeks_ranked" INTEGER NOT NULL,
  "weeks_top_ten" INTEGER NOT NULL
);

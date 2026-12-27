-- Source: PollWeek
CREATE TABLE "cfbd"."poll_week" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  CONSTRAINT "ck_poll_week_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

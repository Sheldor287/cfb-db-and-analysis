-- Source: ScheduleWindow
CREATE TABLE "cfbd"."schedule_window" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "end_date" TIMESTAMPTZ NOT NULL,
  CONSTRAINT "ck_schedule_window_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason'))
);

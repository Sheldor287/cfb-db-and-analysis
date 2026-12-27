-- Source: CalendarWeek
CREATE TABLE "cfbd"."calendar_week" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "end_date" TIMESTAMPTZ NOT NULL,
  "first_game_start" TIMESTAMPTZ NOT NULL,
  "last_game_start" TIMESTAMPTZ NOT NULL,
  CONSTRAINT "ck_calendar_week_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

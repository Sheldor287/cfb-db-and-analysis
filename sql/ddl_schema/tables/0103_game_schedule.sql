-- Source: GameSchedule
CREATE TABLE "cfbd"."game_schedule" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "selection" TEXT NOT NULL,
  "window_ref_id" BIGINT,
  "following_window_ref_id" BIGINT,
  CONSTRAINT "ck_game_schedule_selection_enum" CHECK ("selection" IN ('active', 'next', 'explicit', 'none'))
);

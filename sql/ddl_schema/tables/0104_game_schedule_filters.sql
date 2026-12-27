-- Source: GameSchedule.filters
CREATE TABLE "cfbd"."game_schedule_filters" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "conference" TEXT,
  "classification" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  CONSTRAINT "ck_game_schedule_filters_classification_enum" CHECK ("classification" IN ('fbs', 'fcs'))
);

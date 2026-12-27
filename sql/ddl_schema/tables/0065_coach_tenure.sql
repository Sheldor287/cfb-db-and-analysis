-- Source: CoachTenure
CREATE TABLE "cfbd"."coach_tenure" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "coach_ref_id" BIGINT NOT NULL,
  "team_ref_id" BIGINT NOT NULL,
  "hire_date" TEXT,
  "start_year" INTEGER NOT NULL,
  "end_year" INTEGER,
  "effective_start" TIMESTAMPTZ,
  "effective_end" TIMESTAMPTZ,
  "is_interim" BOOLEAN NOT NULL,
  "active" BOOLEAN NOT NULL,
  "seasons" INTEGER NOT NULL,
  "record_ref_id" BIGINT NOT NULL,
  "attribution_complete" BOOLEAN NOT NULL
);

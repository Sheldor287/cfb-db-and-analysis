-- Source: SeriesHistory.streak
CREATE TABLE "cfbd"."series_history_streak" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "wins" DOUBLE PRECISION NOT NULL,
  "team_id" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

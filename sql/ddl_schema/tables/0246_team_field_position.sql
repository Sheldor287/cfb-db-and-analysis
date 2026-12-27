-- Source: TeamFieldPosition
CREATE TABLE "cfbd"."team_field_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "average_start" DOUBLE PRECISION NOT NULL,
  "average_starting_predicted_points" DOUBLE PRECISION NOT NULL
);

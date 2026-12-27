-- Source: FieldGoalEP
CREATE TABLE "cfbd"."field_goal_ep" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "yards_to_goal" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "expected_points" DOUBLE PRECISION NOT NULL
);

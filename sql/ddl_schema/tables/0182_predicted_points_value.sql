-- Source: PredictedPointsValue
CREATE TABLE "cfbd"."predicted_points_value" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "yard_line" INTEGER NOT NULL,
  "predicted_points" DOUBLE PRECISION NOT NULL
);

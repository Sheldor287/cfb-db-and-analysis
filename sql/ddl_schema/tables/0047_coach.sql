-- Source: Coach
CREATE TABLE "cfbd"."coach" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL,
  "hire_date" TIMESTAMPTZ
);

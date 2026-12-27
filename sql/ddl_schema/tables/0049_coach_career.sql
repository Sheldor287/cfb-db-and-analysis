-- Source: CoachCareer
CREATE TABLE "cfbd"."coach_career" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "win_percentage" DOUBLE PRECISION,
  "seasons" INTEGER NOT NULL,
  "teams" INTEGER NOT NULL,
  "first_year" INTEGER NOT NULL,
  "last_year" INTEGER NOT NULL
);

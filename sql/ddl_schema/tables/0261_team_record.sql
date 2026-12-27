-- Source: TeamRecord
CREATE TABLE "cfbd"."team_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL
);

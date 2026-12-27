-- Source: PollRank
CREATE TABLE "cfbd"."poll_rank" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rank" INTEGER,
  "team_id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT,
  "first_place_votes" INTEGER,
  "points" INTEGER
);

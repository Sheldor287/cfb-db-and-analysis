-- Source: DraftPick
CREATE TABLE "cfbd"."draft_pick" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "college_athlete_id" INTEGER,
  "nfl_athlete_id" INTEGER NOT NULL,
  "college_id" INTEGER NOT NULL,
  "college_team" TEXT NOT NULL,
  "college_conference" TEXT,
  "nfl_team_id" INTEGER NOT NULL,
  "nfl_team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "overall" INTEGER NOT NULL,
  "round" INTEGER NOT NULL,
  "pick" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "height" DOUBLE PRECISION,
  "weight" INTEGER,
  "pre_draft_ranking" INTEGER,
  "pre_draft_position_ranking" INTEGER,
  "pre_draft_grade" INTEGER
);

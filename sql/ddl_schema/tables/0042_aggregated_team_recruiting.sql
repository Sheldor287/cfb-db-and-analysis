-- Source: AggregatedTeamRecruiting
CREATE TABLE "cfbd"."aggregated_team_recruiting" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "position_group" TEXT,
  "average_rating" DOUBLE PRECISION NOT NULL,
  "total_rating" DOUBLE PRECISION NOT NULL,
  "commits" INTEGER NOT NULL,
  "average_stars" DOUBLE PRECISION NOT NULL
);

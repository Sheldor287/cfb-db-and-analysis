-- Source: ConferenceSP.specialTeams
CREATE TABLE "cfbd"."conference_sp_special_teams" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rating" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

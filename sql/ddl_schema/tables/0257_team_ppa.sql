-- Source: TeamPPA
CREATE TABLE "cfbd"."team_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "plays" INTEGER NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL
);

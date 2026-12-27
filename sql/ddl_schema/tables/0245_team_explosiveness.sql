-- Source: TeamExplosiveness
CREATE TABLE "cfbd"."team_explosiveness" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL
);

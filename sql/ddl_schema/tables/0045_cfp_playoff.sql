-- Source: CfpPlayoff
CREATE TABLE "cfbd"."cfp_playoff" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "competition" TEXT NOT NULL,
  "format" TEXT NOT NULL,
  "team_count" INTEGER NOT NULL,
  "status" TEXT NOT NULL,
  "champion_ref_id" BIGINT,
  CONSTRAINT "ck_cfp_playoff_competition_enum" CHECK ("competition" IN ('cfp')),
  CONSTRAINT "ck_cfp_playoff_status_enum" CHECK ("status" IN ('scheduled', 'selected', 'in_progress', 'completed'))
);

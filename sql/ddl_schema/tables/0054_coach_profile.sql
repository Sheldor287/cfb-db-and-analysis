-- Source: CoachProfile
CREATE TABLE "cfbd"."coach_profile" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL,
  "display_name" TEXT,
  "current_team_ref_id" BIGINT,
  "career_ref_id" BIGINT NOT NULL,
  "birth_date" TEXT,
  "alma_mater_ref_id" BIGINT,
  "graduation_year" INTEGER,
  "wikidata_id" TEXT,
  "hall_of_fame_year" INTEGER
);

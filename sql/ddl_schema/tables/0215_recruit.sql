-- Source: Recruit
CREATE TABLE "cfbd"."recruit" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "athlete_id" TEXT,
  "recruit_type" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "ranking" INTEGER,
  "name" TEXT NOT NULL,
  "school" TEXT,
  "committed_to" TEXT,
  "position" TEXT,
  "height" DOUBLE PRECISION,
  "weight" INTEGER,
  "stars" INTEGER,
  "rating" DOUBLE PRECISION,
  "city" TEXT,
  "state_province" TEXT,
  "country" TEXT,
  CONSTRAINT "ck_recruit_recruit_type_enum" CHECK ("recruit_type" IN ('JUCO', 'PrepSchool', 'HighSchool'))
);

-- Source: TeamCoreRating
CREATE TABLE "cfbd"."team_core_rating" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "through_season_type" TEXT NOT NULL,
  "through_week" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "overall" DOUBLE PRECISION NOT NULL,
  "offense" DOUBLE PRECISION NOT NULL,
  "defense" DOUBLE PRECISION NOT NULL,
  "offense_plays" INTEGER NOT NULL,
  "defense_plays" INTEGER NOT NULL,
  "model_version" TEXT NOT NULL,
  CONSTRAINT "ck_team_core_rating_through_season_type_enum" CHECK ("through_season_type" IN ('regular', 'postseason'))
);

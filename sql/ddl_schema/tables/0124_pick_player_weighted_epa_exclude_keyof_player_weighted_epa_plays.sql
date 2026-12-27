-- Source: Pick_PlayerWeightedEPA.Exclude_keyofPlayerWeightedEPA.plays__
CREATE TABLE "cfbd"."pick_player_weighted_epa_exclude_keyof_player_weighted_epa_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "wepa" DOUBLE PRECISION NOT NULL
);

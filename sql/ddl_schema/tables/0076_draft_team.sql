-- Source: DraftTeam
CREATE TABLE "cfbd"."draft_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "location" TEXT NOT NULL,
  "nickname" TEXT,
  "display_name" TEXT,
  "logo" TEXT
);

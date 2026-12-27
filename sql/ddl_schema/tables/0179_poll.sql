-- Source: Poll
CREATE TABLE "cfbd"."poll" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "poll" TEXT NOT NULL,
  "is_final" BOOLEAN
);

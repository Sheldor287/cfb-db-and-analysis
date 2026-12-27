-- Source: UserFeatureAccess
CREATE TABLE "cfbd"."user_feature_access" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "adjusted_metrics" BOOLEAN NOT NULL,
  "weather" BOOLEAN NOT NULL,
  "scoreboard" BOOLEAN NOT NULL,
  "live_play_by_play" BOOLEAN NOT NULL,
  "graph_ql" BOOLEAN NOT NULL
);

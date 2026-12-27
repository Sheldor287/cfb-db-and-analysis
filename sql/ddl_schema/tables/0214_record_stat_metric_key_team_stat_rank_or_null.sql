-- Source: Record_StatMetricKey.TeamStatRank-or-null_
CREATE TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "ppa_ref_id" BIGINT NOT NULL,
  "success_rate_ref_id" BIGINT NOT NULL,
  "explosiveness_ref_id" BIGINT NOT NULL,
  "standard_downs_success_rate_ref_id" BIGINT NOT NULL,
  "passing_downs_success_rate_ref_id" BIGINT NOT NULL,
  "passing_plays_ppa_ref_id" BIGINT NOT NULL,
  "rushing_plays_ppa_ref_id" BIGINT NOT NULL,
  "passing_plays_explosiveness_ref_id" BIGINT NOT NULL,
  "rushing_plays_explosiveness_ref_id" BIGINT NOT NULL,
  "line_yards_ref_id" BIGINT NOT NULL,
  "second_level_yards_ref_id" BIGINT NOT NULL,
  "open_field_yards_ref_id" BIGINT NOT NULL,
  "stuff_rate_ref_id" BIGINT NOT NULL,
  "power_success_ref_id" BIGINT NOT NULL,
  "havoc_total_ref_id" BIGINT NOT NULL,
  "havoc_front_seven_ref_id" BIGINT NOT NULL,
  "havoc_db_ref_id" BIGINT NOT NULL,
  "points_per_opportunity_ref_id" BIGINT NOT NULL,
  "field_position_average_start_ref_id" BIGINT NOT NULL,
  "field_position_average_predicted_points_ref_id" BIGINT NOT NULL
);

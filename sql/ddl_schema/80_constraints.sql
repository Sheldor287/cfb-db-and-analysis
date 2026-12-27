-- Foreign keys to enforced unique keys only. PostgreSQL defaults to NO ACTION.
ALTER TABLE "cfbd"."adjusted_team_metrics_epa"
  ADD CONSTRAINT "fk_adjusted_team_metrics_epa_parent_row_id_adjusted_te_3570987e" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_team_metrics_epa_allowed"
  ADD CONSTRAINT "fk_adjusted_team_metrics_epa_allowed_parent_row_id_adj_5b001d49" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_team_metrics_success_rate"
  ADD CONSTRAINT "fk_adjusted_team_metrics_success_rate_parent_row_id_ad_08c06d51" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_team_metrics_success_rate_allowed"
  ADD CONSTRAINT "fk_adjusted_team_metrics_success_rate_allowed_parent_r_210734cd" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_team_metrics_rushing"
  ADD CONSTRAINT "fk_adjusted_team_metrics_rushing_parent_row_id_adjuste_5345c2fa" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_team_metrics_rushing_allowed"
  ADD CONSTRAINT "fk_adjusted_team_metrics_rushing_allowed_parent_row_id_7159ef8d" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_ppa_r_da644c8d" FOREIGN KEY ("ppa_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_succe_caa19b06" FOREIGN KEY ("success_rate_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_explo_fcddfb04" FOREIGN KEY ("explosiveness_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_stand_5217b246" FOREIGN KEY ("standard_downs_success_rate_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_passi_02376890" FOREIGN KEY ("passing_downs_success_rate_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_passi_09ca22d8" FOREIGN KEY ("passing_plays_ppa_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_rushi_ec519e85" FOREIGN KEY ("rushing_plays_ppa_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_passi_a059331e" FOREIGN KEY ("passing_plays_explosiveness_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_rushi_d9384b45" FOREIGN KEY ("rushing_plays_explosiveness_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_line__1c35517e" FOREIGN KEY ("line_yards_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_secon_1e812ec2" FOREIGN KEY ("second_level_yards_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_open__63e7e42e" FOREIGN KEY ("open_field_yards_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_stuff_ccfe6454" FOREIGN KEY ("stuff_rate_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_power_cd2f9ca2" FOREIGN KEY ("power_success_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_havoc_397034c2" FOREIGN KEY ("havoc_total_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_havoc_2408e508" FOREIGN KEY ("havoc_front_seven_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_havoc_a724e6e1" FOREIGN KEY ("havoc_db_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_point_16c7fa0b" FOREIGN KEY ("points_per_opportunity_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_field_dd13d4c5" FOREIGN KEY ("field_position_average_start_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."record_stat_metric_key_team_stat_rank_or_null"
  ADD CONSTRAINT "fk_record_stat_metric_key_team_stat_rank_or_null_field_16d9e897" FOREIGN KEY ("field_position_average_predicted_points_ref_id")
  REFERENCES "cfbd"."team_stat_rank" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_stat_rankings"
  ADD CONSTRAINT "fk_team_season_stat_rankings_offense_ref_id_record_sta_493b05a8" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_stat_rankings"
  ADD CONSTRAINT "fk_team_season_stat_rankings_defense_ref_id_record_sta_2e763ac3" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_offense"
  ADD CONSTRAINT "fk_team_season_advanced_stats_offense_parent_row_id_te_550d544d" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_offense_passing_plays"
  ADD CONSTRAINT "fk_team_season_advanced_stats_offense_passing_plays_pa_2407c023" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_offense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_offense_rushing_plays"
  ADD CONSTRAINT "fk_team_season_advanced_stats_offense_rushing_plays_pa_69309bdd" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_offense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_offense_passing_downs"
  ADD CONSTRAINT "fk_team_season_advanced_stats_offense_passing_downs_pa_761a3058" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_offense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_offense_standard_downs"
  ADD CONSTRAINT "fk_team_season_advanced_stats_offense_standard_downs_p_7797707b" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_offense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_offense_havoc"
  ADD CONSTRAINT "fk_team_season_advanced_stats_offense_havoc_parent_row_f22dab29" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_offense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_offense_field_position"
  ADD CONSTRAINT "fk_team_season_advanced_stats_offense_field_position_p_944af9d2" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_offense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_defense"
  ADD CONSTRAINT "fk_team_season_advanced_stats_defense_parent_row_id_te_b7a2e942" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_defense_passing_plays"
  ADD CONSTRAINT "fk_team_season_advanced_stats_defense_passing_plays_pa_02a5e3ab" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_defense_rushing_plays"
  ADD CONSTRAINT "fk_team_season_advanced_stats_defense_rushing_plays_pa_df6ec7d3" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_defense_passing_downs"
  ADD CONSTRAINT "fk_team_season_advanced_stats_defense_passing_downs_pa_cd005e33" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_defense_standard_downs"
  ADD CONSTRAINT "fk_team_season_advanced_stats_defense_standard_downs_p_a00c5c78" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_defense_havoc"
  ADD CONSTRAINT "fk_team_season_advanced_stats_defense_havoc_parent_row_48a149bb" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_advanced_stats_defense_field_position"
  ADD CONSTRAINT "fk_team_season_advanced_stats_defense_field_position_p_9b943a9b" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_advanced_stats_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_player_ppa"
  ADD CONSTRAINT "fk_team_season_player_ppa_average_ppa_ref_id_team_seas_d24aaa4b" FOREIGN KEY ("average_ppa_ref_id")
  REFERENCES "cfbd"."team_season_player_ppa_values" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_player_ppa"
  ADD CONSTRAINT "fk_team_season_player_ppa_total_ppa_ref_id_team_season_f0c523e0" FOREIGN KEY ("total_ppa_ref_id")
  REFERENCES "cfbd"."team_season_player_ppa_values" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_player_usage_usage"
  ADD CONSTRAINT "fk_team_season_player_usage_usage_parent_row_id_team_s_e3f52a8e" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_player_usage" ("cfbd_id");

ALTER TABLE "cfbd"."passing_locations"
  ADD CONSTRAINT "fk_passing_locations_short_left_ref_id_passing_locatio_cb49a2cb" FOREIGN KEY ("short_left_ref_id")
  REFERENCES "cfbd"."passing_location_production" ("cfbd_id");

ALTER TABLE "cfbd"."passing_locations"
  ADD CONSTRAINT "fk_passing_locations_short_middle_ref_id_passing_locat_98d1eb63" FOREIGN KEY ("short_middle_ref_id")
  REFERENCES "cfbd"."passing_location_production" ("cfbd_id");

ALTER TABLE "cfbd"."passing_locations"
  ADD CONSTRAINT "fk_passing_locations_short_right_ref_id_passing_locati_5ef99c34" FOREIGN KEY ("short_right_ref_id")
  REFERENCES "cfbd"."passing_location_production" ("cfbd_id");

ALTER TABLE "cfbd"."passing_locations"
  ADD CONSTRAINT "fk_passing_locations_deep_left_ref_id_passing_location_93fb3659" FOREIGN KEY ("deep_left_ref_id")
  REFERENCES "cfbd"."passing_location_production" ("cfbd_id");

ALTER TABLE "cfbd"."passing_locations"
  ADD CONSTRAINT "fk_passing_locations_deep_middle_ref_id_passing_locati_4afcb94f" FOREIGN KEY ("deep_middle_ref_id")
  REFERENCES "cfbd"."passing_location_production" ("cfbd_id");

ALTER TABLE "cfbd"."passing_locations"
  ADD CONSTRAINT "fk_passing_locations_deep_right_ref_id_passing_locatio_53524a2f" FOREIGN KEY ("deep_right_ref_id")
  REFERENCES "cfbd"."passing_location_production" ("cfbd_id");

ALTER TABLE "cfbd"."passing_locations"
  ADD CONSTRAINT "fk_passing_locations_unknown_ref_id_passing_location_production" FOREIGN KEY ("unknown_ref_id")
  REFERENCES "cfbd"."passing_location_production" ("cfbd_id");

ALTER TABLE "cfbd"."passing_production"
  ADD CONSTRAINT "fk_passing_production_locations_ref_id_passing_locations" FOREIGN KEY ("locations_ref_id")
  REFERENCES "cfbd"."passing_locations" ("cfbd_id");

ALTER TABLE "cfbd"."team_passing_season"
  ADD CONSTRAINT "fk_team_passing_season_offense_ref_id_passing_production" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."passing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_passing_season"
  ADD CONSTRAINT "fk_team_passing_season_defense_ref_id_passing_production" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."passing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_production_directions"
  ADD CONSTRAINT "fk_team_rushing_production_directions_parent_row_id_te_10baed55" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_rushing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_production_directions"
  ADD CONSTRAINT "fk_team_rushing_production_directions_unknown_ref_id_r_215f49bb" FOREIGN KEY ("unknown_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_production_directions"
  ADD CONSTRAINT "fk_team_rushing_production_directions_right_ref_id_rus_8133a9c8" FOREIGN KEY ("right_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_production_directions"
  ADD CONSTRAINT "fk_team_rushing_production_directions_middle_ref_id_ru_075a8dfe" FOREIGN KEY ("middle_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_production_directions"
  ADD CONSTRAINT "fk_team_rushing_production_directions_left_ref_id_rush_943b5dbb" FOREIGN KEY ("left_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_season"
  ADD CONSTRAINT "fk_team_rushing_season_offense_ref_id_team_rushing_production" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_rushing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_season"
  ADD CONSTRAINT "fk_team_rushing_season_defense_ref_id_team_rushing_production" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_rushing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview"
  ADD CONSTRAINT "fk_team_season_overview_advanced_ref_id_team_season_ad_3c0b3694" FOREIGN KEY ("advanced_ref_id")
  REFERENCES "cfbd"."team_season_advanced_stats" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview"
  ADD CONSTRAINT "fk_team_season_overview_passing_ref_id_team_passing_season" FOREIGN KEY ("passing_ref_id")
  REFERENCES "cfbd"."team_passing_season" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview"
  ADD CONSTRAINT "fk_team_season_overview_rushing_ref_id_team_rushing_season" FOREIGN KEY ("rushing_ref_id")
  REFERENCES "cfbd"."team_rushing_season" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview"
  ADD CONSTRAINT "fk_team_season_overview_stat_rankings_ref_id_team_seas_ec0308ec" FOREIGN KEY ("stat_rankings_ref_id")
  REFERENCES "cfbd"."team_season_stat_rankings" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_players"
  ADD CONSTRAINT "fk_team_season_overview_players_parent_row_id_team_sea_48e94ab8" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_record"
  ADD CONSTRAINT "fk_team_season_overview_record_parent_row_id_team_seas_36a825fb" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings"
  ADD CONSTRAINT "fk_team_season_overview_ratings_parent_row_id_team_sea_a5fc878b" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings"
  ADD CONSTRAINT "fk_team_season_overview_ratings_srs_ref_id_team_season_0b28e246" FOREIGN KEY ("srs_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_sp"
  ADD CONSTRAINT "fk_team_season_overview_ratings_sp_parent_row_id_team__10d2c062" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview_ratings" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_sp"
  ADD CONSTRAINT "fk_team_season_overview_ratings_sp_special_teams_ref_i_6a6c57ef" FOREIGN KEY ("special_teams_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_sp"
  ADD CONSTRAINT "fk_team_season_overview_ratings_sp_defense_ref_id_team_9849a5b0" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_sp"
  ADD CONSTRAINT "fk_team_season_overview_ratings_sp_offense_ref_id_team_fe66d305" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_sp"
  ADD CONSTRAINT "fk_team_season_overview_ratings_sp_overall_ref_id_team_2c97859d" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_core"
  ADD CONSTRAINT "fk_team_season_overview_ratings_core_parent_row_id_tea_6feb5546" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview_ratings" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_core"
  ADD CONSTRAINT "fk_team_season_overview_ratings_core_defense_ref_id_te_0ce3234f" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_core"
  ADD CONSTRAINT "fk_team_season_overview_ratings_core_offense_ref_id_te_e393848c" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_core"
  ADD CONSTRAINT "fk_team_season_overview_ratings_core_overall_ref_id_te_04670f33" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_fpi"
  ADD CONSTRAINT "fk_team_season_overview_ratings_fpi_parent_row_id_team_ba02b53d" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview_ratings" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_fpi"
  ADD CONSTRAINT "fk_team_season_overview_ratings_fpi_special_teams_ref__fc2d532d" FOREIGN KEY ("special_teams_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_fpi"
  ADD CONSTRAINT "fk_team_season_overview_ratings_fpi_defense_ref_id_tea_0a936309" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_fpi"
  ADD CONSTRAINT "fk_team_season_overview_ratings_fpi_offense_ref_id_tea_5db72b39" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_overview_ratings_fpi"
  ADD CONSTRAINT "fk_team_season_overview_ratings_fpi_overall_ref_id_tea_93ed44e5" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."team"
  ADD CONSTRAINT "fk_team_location_ref_id_venue" FOREIGN KEY ("location_ref_id")
  REFERENCES "cfbd"."venue" ("cfbd_id");

ALTER TABLE "cfbd"."team_alternate_names"
  ADD CONSTRAINT "fk_team_alternate_names_parent_row_id_team" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team" ("cfbd_id");

ALTER TABLE "cfbd"."team_logos"
  ADD CONSTRAINT "fk_team_logos_parent_row_id_team" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team" ("cfbd_id");

ALTER TABLE "cfbd"."roster_player_recruit_ids"
  ADD CONSTRAINT "fk_roster_player_recruit_ids_parent_row_id_roster_player" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."roster_player" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_success_rate"
  ADD CONSTRAINT "fk_player_season_success_rate_passing_ref_id_player_su_b994fd20" FOREIGN KEY ("passing_ref_id")
  REFERENCES "cfbd"."player_success_rate_split" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_success_rate"
  ADD CONSTRAINT "fk_player_season_success_rate_rushing_ref_id_player_su_f2a7dfcb" FOREIGN KEY ("rushing_ref_id")
  REFERENCES "cfbd"."player_success_rate_split" ("cfbd_id");

ALTER TABLE "cfbd"."player_game_success_rate"
  ADD CONSTRAINT "fk_player_game_success_rate_passing_ref_id_player_succ_47f05dc9" FOREIGN KEY ("passing_ref_id")
  REFERENCES "cfbd"."player_success_rate_split" ("cfbd_id");

ALTER TABLE "cfbd"."player_game_success_rate"
  ADD CONSTRAINT "fk_player_game_success_rate_rushing_ref_id_player_succ_dbf33361" FOREIGN KEY ("rushing_ref_id")
  REFERENCES "cfbd"."player_success_rate_split" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_offense"
  ADD CONSTRAINT "fk_advanced_season_stat_offense_parent_row_id_advanced_89bede8c" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_offense_passing_plays"
  ADD CONSTRAINT "fk_advanced_season_stat_offense_passing_plays_parent_r_8b1bb4d0" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_offense_rushing_plays"
  ADD CONSTRAINT "fk_advanced_season_stat_offense_rushing_plays_parent_r_ee572b89" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_offense_passing_downs"
  ADD CONSTRAINT "fk_advanced_season_stat_offense_passing_downs_parent_r_24e7eca9" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_offense_standard_downs"
  ADD CONSTRAINT "fk_advanced_season_stat_offense_standard_downs_parent__1c2dfafd" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_offense_havoc"
  ADD CONSTRAINT "fk_advanced_season_stat_offense_havoc_parent_row_id_ad_fe2316a2" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_offense_field_position"
  ADD CONSTRAINT "fk_advanced_season_stat_offense_field_position_parent__705f81ef" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_defense"
  ADD CONSTRAINT "fk_advanced_season_stat_defense_parent_row_id_advanced_0a4f09af" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_defense_passing_plays"
  ADD CONSTRAINT "fk_advanced_season_stat_defense_passing_plays_parent_r_bdc0dd8c" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_defense_rushing_plays"
  ADD CONSTRAINT "fk_advanced_season_stat_defense_rushing_plays_parent_r_bb132bd1" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_defense_passing_downs"
  ADD CONSTRAINT "fk_advanced_season_stat_defense_passing_downs_parent_r_fc969fca" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_defense_standard_downs"
  ADD CONSTRAINT "fk_advanced_season_stat_defense_standard_downs_parent__e0f16d88" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_defense_havoc"
  ADD CONSTRAINT "fk_advanced_season_stat_defense_havoc_parent_row_id_ad_76d5ca1f" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_season_stat_defense_field_position"
  ADD CONSTRAINT "fk_advanced_season_stat_defense_field_position_parent__10297859" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_season_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_offense"
  ADD CONSTRAINT "fk_advanced_game_stat_offense_parent_row_id_advanced_game_stat" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_offense_passing_plays"
  ADD CONSTRAINT "fk_advanced_game_stat_offense_passing_plays_parent_row_6e0d9fc1" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_offense_rushing_plays"
  ADD CONSTRAINT "fk_advanced_game_stat_offense_rushing_plays_parent_row_9ae7c679" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_offense_passing_downs"
  ADD CONSTRAINT "fk_advanced_game_stat_offense_passing_downs_parent_row_c98ec151" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_offense_standard_downs"
  ADD CONSTRAINT "fk_advanced_game_stat_offense_standard_downs_parent_ro_fcdc8f5c" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_offense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_defense"
  ADD CONSTRAINT "fk_advanced_game_stat_defense_parent_row_id_advanced_game_stat" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_defense_passing_plays"
  ADD CONSTRAINT "fk_advanced_game_stat_defense_passing_plays_parent_row_3618c115" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_defense_rushing_plays"
  ADD CONSTRAINT "fk_advanced_game_stat_defense_rushing_plays_parent_row_0a817c69" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_defense_passing_downs"
  ADD CONSTRAINT "fk_advanced_game_stat_defense_passing_downs_parent_row_e8e4763b" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_game_stat_defense_standard_downs"
  ADD CONSTRAINT "fk_advanced_game_stat_defense_standard_downs_parent_ro_5ea505f5" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_game_stat_defense" ("cfbd_id");

ALTER TABLE "cfbd"."game_havoc_stats_offense"
  ADD CONSTRAINT "fk_game_havoc_stats_offense_parent_row_id_game_havoc_stats" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_havoc_stats" ("cfbd_id");

ALTER TABLE "cfbd"."game_havoc_stats_defense"
  ADD CONSTRAINT "fk_game_havoc_stats_defense_parent_row_id_game_havoc_stats" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_havoc_stats" ("cfbd_id");

ALTER TABLE "cfbd"."rushing_play"
  ADD CONSTRAINT "fk_rushing_play_clock_ref_id_rushing_play_clock" FOREIGN KEY ("clock_ref_id")
  REFERENCES "cfbd"."rushing_play_clock" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_season_directions"
  ADD CONSTRAINT "fk_player_rushing_season_directions_parent_row_id_play_57b48ff7" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_rushing_season" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_season_directions"
  ADD CONSTRAINT "fk_player_rushing_season_directions_unknown_ref_id_rus_263f9e8c" FOREIGN KEY ("unknown_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_season_directions"
  ADD CONSTRAINT "fk_player_rushing_season_directions_right_ref_id_rushi_4bf4258c" FOREIGN KEY ("right_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_season_directions"
  ADD CONSTRAINT "fk_player_rushing_season_directions_middle_ref_id_rush_38a593bd" FOREIGN KEY ("middle_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_season_directions"
  ADD CONSTRAINT "fk_player_rushing_season_directions_left_ref_id_rushin_82961006" FOREIGN KEY ("left_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_game_directions"
  ADD CONSTRAINT "fk_player_rushing_game_directions_parent_row_id_player_c7958a67" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_rushing_game" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_game_directions"
  ADD CONSTRAINT "fk_player_rushing_game_directions_unknown_ref_id_rushi_010cc23d" FOREIGN KEY ("unknown_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_game_directions"
  ADD CONSTRAINT "fk_player_rushing_game_directions_right_ref_id_rushing_0a90aa2b" FOREIGN KEY ("right_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_game_directions"
  ADD CONSTRAINT "fk_player_rushing_game_directions_middle_ref_id_rushin_326c8d6a" FOREIGN KEY ("middle_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_rushing_game_directions"
  ADD CONSTRAINT "fk_player_rushing_game_directions_left_ref_id_rushing__090b3434" FOREIGN KEY ("left_ref_id")
  REFERENCES "cfbd"."rushing_direction_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_game"
  ADD CONSTRAINT "fk_team_rushing_game_offense_ref_id_team_rushing_production" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_rushing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_rushing_game"
  ADD CONSTRAINT "fk_team_rushing_game_defense_ref_id_team_rushing_production" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_rushing_production" ("cfbd_id");

ALTER TABLE "cfbd"."recruit_hometown_info"
  ADD CONSTRAINT "fk_recruit_hometown_info_parent_row_id_recruit" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."recruit" ("cfbd_id");

ALTER TABLE "cfbd"."team_sp_offense"
  ADD CONSTRAINT "fk_team_sp_offense_parent_row_id_team_sp" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_sp" ("cfbd_id");

ALTER TABLE "cfbd"."team_sp_defense"
  ADD CONSTRAINT "fk_team_sp_defense_parent_row_id_team_sp" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_sp" ("cfbd_id");

ALTER TABLE "cfbd"."team_sp_defense_havoc"
  ADD CONSTRAINT "fk_team_sp_defense_havoc_parent_row_id_team_sp_defense" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_sp_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_sp_special_teams"
  ADD CONSTRAINT "fk_team_sp_special_teams_parent_row_id_team_sp" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_sp" ("cfbd_id");

ALTER TABLE "cfbd"."conference_sp_offense"
  ADD CONSTRAINT "fk_conference_sp_offense_parent_row_id_conference_sp" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."conference_sp" ("cfbd_id");

ALTER TABLE "cfbd"."conference_sp_defense"
  ADD CONSTRAINT "fk_conference_sp_defense_parent_row_id_conference_sp" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."conference_sp" ("cfbd_id");

ALTER TABLE "cfbd"."conference_sp_defense_havoc"
  ADD CONSTRAINT "fk_conference_sp_defense_havoc_parent_row_id_conferenc_5cc2dad7" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."conference_sp_defense" ("cfbd_id");

ALTER TABLE "cfbd"."conference_sp_special_teams"
  ADD CONSTRAINT "fk_conference_sp_special_teams_parent_row_id_conference_sp" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."conference_sp" ("cfbd_id");

ALTER TABLE "cfbd"."team_fpi_resume_ranks"
  ADD CONSTRAINT "fk_team_fpi_resume_ranks_parent_row_id_team_fpi" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_fpi" ("cfbd_id");

ALTER TABLE "cfbd"."team_fpi_efficiencies"
  ADD CONSTRAINT "fk_team_fpi_efficiencies_parent_row_id_team_fpi" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_fpi" ("cfbd_id");

ALTER TABLE "cfbd"."punting_play"
  ADD CONSTRAINT "fk_punting_play_clock_ref_id_punting_play_clock" FOREIGN KEY ("clock_ref_id")
  REFERENCES "cfbd"."punting_play_clock" ("cfbd_id");

ALTER TABLE "cfbd"."player_punting_season"
  ADD CONSTRAINT "fk_player_punting_season_punting_ref_id_player_punting_487b30e6" FOREIGN KEY ("punting_ref_id")
  REFERENCES "cfbd"."player_punting_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_punting_season"
  ADD CONSTRAINT "fk_player_punting_season_returning_ref_id_player_punt__f8263a1f" FOREIGN KEY ("returning_ref_id")
  REFERENCES "cfbd"."player_punt_return_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_punting_game"
  ADD CONSTRAINT "fk_player_punting_game_punting_ref_id_player_punting_production" FOREIGN KEY ("punting_ref_id")
  REFERENCES "cfbd"."player_punting_production" ("cfbd_id");

ALTER TABLE "cfbd"."player_punting_game"
  ADD CONSTRAINT "fk_player_punting_game_returning_ref_id_player_punt_re_725f1c96" FOREIGN KEY ("returning_ref_id")
  REFERENCES "cfbd"."player_punt_return_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_punting_season"
  ADD CONSTRAINT "fk_team_punting_season_punting_ref_id_team_punting_production" FOREIGN KEY ("punting_ref_id")
  REFERENCES "cfbd"."team_punting_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_punting_season"
  ADD CONSTRAINT "fk_team_punting_season_returning_ref_id_team_punting_production" FOREIGN KEY ("returning_ref_id")
  REFERENCES "cfbd"."team_punting_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_punting_game"
  ADD CONSTRAINT "fk_team_punting_game_punting_ref_id_team_punting_production" FOREIGN KEY ("punting_ref_id")
  REFERENCES "cfbd"."team_punting_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_punting_game"
  ADD CONSTRAINT "fk_team_punting_game_returning_ref_id_team_punting_production" FOREIGN KEY ("returning_ref_id")
  REFERENCES "cfbd"."team_punting_production" ("cfbd_id");

ALTER TABLE "cfbd"."play_clock"
  ADD CONSTRAINT "fk_play_clock_parent_row_id_play" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."play" ("cfbd_id");

ALTER TABLE "cfbd"."play_stat_clock"
  ADD CONSTRAINT "fk_play_stat_clock_parent_row_id_play_stat" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."play_stat" ("cfbd_id");

ALTER TABLE "cfbd"."playoff_participant"
  ADD CONSTRAINT "fk_playoff_participant_team_ref_id_playoff_team" FOREIGN KEY ("team_ref_id")
  REFERENCES "cfbd"."playoff_team" ("cfbd_id");

ALTER TABLE "cfbd"."playoff_matchup_slot"
  ADD CONSTRAINT "fk_playoff_matchup_slot_participant_ref_id_playoff_team" FOREIGN KEY ("participant_ref_id")
  REFERENCES "cfbd"."playoff_team" ("cfbd_id");

ALTER TABLE "cfbd"."playoff_matchup_slot"
  ADD CONSTRAINT "fk_playoff_matchup_slot_source_ref_id_playoff_matchup__2f48f1de" FOREIGN KEY ("source_ref_id")
  REFERENCES "cfbd"."playoff_matchup_slot_source" ("cfbd_id");

ALTER TABLE "cfbd"."playoff_linked_game"
  ADD CONSTRAINT "fk_playoff_linked_game_home_team_ref_id_playoff_team" FOREIGN KEY ("home_team_ref_id")
  REFERENCES "cfbd"."playoff_team" ("cfbd_id");

ALTER TABLE "cfbd"."playoff_linked_game"
  ADD CONSTRAINT "fk_playoff_linked_game_away_team_ref_id_playoff_team" FOREIGN KEY ("away_team_ref_id")
  REFERENCES "cfbd"."playoff_team" ("cfbd_id");

ALTER TABLE "cfbd"."playoff_matchup"
  ADD CONSTRAINT "fk_playoff_matchup_game_ref_id_playoff_linked_game" FOREIGN KEY ("game_ref_id")
  REFERENCES "cfbd"."playoff_linked_game" ("cfbd_id");

ALTER TABLE "cfbd"."playoff_matchup"
  ADD CONSTRAINT "fk_playoff_matchup_advances_to_ref_id_playoff_advancement" FOREIGN KEY ("advances_to_ref_id")
  REFERENCES "cfbd"."playoff_advancement" ("cfbd_id");

ALTER TABLE "cfbd"."cfp_playoff"
  ADD CONSTRAINT "fk_cfp_playoff_champion_ref_id_playoff_team" FOREIGN KEY ("champion_ref_id")
  REFERENCES "cfbd"."playoff_team" ("cfbd_id");

ALTER TABLE "cfbd"."player_usage_usage"
  ADD CONSTRAINT "fk_player_usage_usage_parent_row_id_player_usage" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_usage" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_overview_ppa_average"
  ADD CONSTRAINT "fk_player_season_overview_ppa_average_parent_row_id_pl_2a8ce2ed" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_overview_ppa" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_overview_ppa_total"
  ADD CONSTRAINT "fk_player_season_overview_ppa_total_parent_row_id_play_32d050b6" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_overview_ppa" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_overview"
  ADD CONSTRAINT "fk_player_season_overview_ppa_ref_id_player_season_overview_ppa" FOREIGN KEY ("ppa_ref_id")
  REFERENCES "cfbd"."player_season_overview_ppa" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_overview_box_score_stats"
  ADD CONSTRAINT "fk_player_season_overview_box_score_stats_parent_row_i_f19bd7fd" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_overview" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_overview_usage"
  ADD CONSTRAINT "fk_player_season_overview_usage_parent_row_id_player_s_abd667b1" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_overview" ("cfbd_id");

ALTER TABLE "cfbd"."passing_play"
  ADD CONSTRAINT "fk_passing_play_clock_ref_id_passing_play_clock" FOREIGN KEY ("clock_ref_id")
  REFERENCES "cfbd"."passing_play_clock" ("cfbd_id");

ALTER TABLE "cfbd"."player_passing_season"
  ADD CONSTRAINT "fk_player_passing_season_locations_ref_id_passing_locations" FOREIGN KEY ("locations_ref_id")
  REFERENCES "cfbd"."passing_locations" ("cfbd_id");

ALTER TABLE "cfbd"."player_passing_game"
  ADD CONSTRAINT "fk_player_passing_game_locations_ref_id_passing_locations" FOREIGN KEY ("locations_ref_id")
  REFERENCES "cfbd"."passing_locations" ("cfbd_id");

ALTER TABLE "cfbd"."team_passing_game"
  ADD CONSTRAINT "fk_team_passing_game_offense_ref_id_passing_production" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."passing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_passing_game"
  ADD CONSTRAINT "fk_team_passing_game_defense_ref_id_passing_production" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."passing_production" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_predicted_points_added_offense"
  ADD CONSTRAINT "fk_team_season_predicted_points_added_offense_parent_r_5bb95edb" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_predicted_points_added" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_predicted_points_added_offense_cumulative"
  ADD CONSTRAINT "fk_team_season_predicted_points_added_offense_cumulati_728b6479" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_predicted_points_added_offense" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_predicted_points_added_defense"
  ADD CONSTRAINT "fk_team_season_predicted_points_added_defense_parent_r_360fc03c" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_predicted_points_added" ("cfbd_id");

ALTER TABLE "cfbd"."team_season_predicted_points_added_defense_cumulative"
  ADD CONSTRAINT "fk_team_season_predicted_points_added_defense_cumulati_4a506968" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_predicted_points_added_defense" ("cfbd_id");

ALTER TABLE "cfbd"."team_game_predicted_points_added_offense"
  ADD CONSTRAINT "fk_team_game_predicted_points_added_offense_parent_row_892af2dd" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_game_predicted_points_added" ("cfbd_id");

ALTER TABLE "cfbd"."team_game_predicted_points_added_defense"
  ADD CONSTRAINT "fk_team_game_predicted_points_added_defense_parent_row_57fb2cca" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_game_predicted_points_added" ("cfbd_id");

ALTER TABLE "cfbd"."player_game_predicted_points_added_average_ppa"
  ADD CONSTRAINT "fk_player_game_predicted_points_added_average_ppa_pare_385293d6" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_game_predicted_points_added" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_predicted_points_added_average_ppa"
  ADD CONSTRAINT "fk_player_season_predicted_points_added_average_ppa_pa_fd44837b" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_predicted_points_added" ("cfbd_id");

ALTER TABLE "cfbd"."player_season_predicted_points_added_total_ppa"
  ADD CONSTRAINT "fk_player_season_predicted_points_added_total_ppa_pare_f7e5b443" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_predicted_points_added" ("cfbd_id");

ALTER TABLE "cfbd"."live_game_team_line_scores"
  ADD CONSTRAINT "fk_live_game_team_line_scores_parent_row_id_live_game_team" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."live_game_team" ("cfbd_id");

ALTER TABLE "cfbd"."user_info"
  ADD CONSTRAINT "fk_user_info_features_ref_id_user_feature_access" FOREIGN KEY ("features_ref_id")
  REFERENCES "cfbd"."user_feature_access" ("cfbd_id");

ALTER TABLE "cfbd"."user_info_products"
  ADD CONSTRAINT "fk_user_info_products_parent_row_id_user_info" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."user_info" ("cfbd_id");

ALTER TABLE "cfbd"."user_usage"
  ADD CONSTRAINT "fk_user_usage_window_ref_id_user_usage_window" FOREIGN KEY ("window_ref_id")
  REFERENCES "cfbd"."user_usage_window" ("cfbd_id");

ALTER TABLE "cfbd"."user_usage"
  ADD CONSTRAINT "fk_user_usage_totals_ref_id_user_usage_totals" FOREIGN KEY ("totals_ref_id")
  REFERENCES "cfbd"."user_usage_totals" ("cfbd_id");

ALTER TABLE "cfbd"."game"
  ADD CONSTRAINT "fk_game_playoff_ref_id_game_playoff" FOREIGN KEY ("playoff_ref_id")
  REFERENCES "cfbd"."game_playoff" ("cfbd_id");

ALTER TABLE "cfbd"."game_home_line_scores"
  ADD CONSTRAINT "fk_game_home_line_scores_parent_row_id_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game" ("cfbd_id");

ALTER TABLE "cfbd"."game_away_line_scores"
  ADD CONSTRAINT "fk_game_away_line_scores_parent_row_id_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_selected_odds"
  ADD CONSTRAINT "fk_preview_section_selected_odds_data_ref_id_selected_odds" FOREIGN KEY ("data_ref_id")
  REFERENCES "cfbd"."selected_odds" ("cfbd_id");

ALTER TABLE "cfbd"."schedule_game"
  ADD CONSTRAINT "fk_schedule_game_venue_ref_id_preview_venue" FOREIGN KEY ("venue_ref_id")
  REFERENCES "cfbd"."preview_venue" ("cfbd_id");

ALTER TABLE "cfbd"."schedule_game"
  ADD CONSTRAINT "fk_schedule_game_home_team_ref_id_preview_team_identity" FOREIGN KEY ("home_team_ref_id")
  REFERENCES "cfbd"."preview_team_identity" ("cfbd_id");

ALTER TABLE "cfbd"."schedule_game"
  ADD CONSTRAINT "fk_schedule_game_away_team_ref_id_preview_team_identity" FOREIGN KEY ("away_team_ref_id")
  REFERENCES "cfbd"."preview_team_identity" ("cfbd_id");

ALTER TABLE "cfbd"."schedule_game"
  ADD CONSTRAINT "fk_schedule_game_playoff_ref_id_game_playoff" FOREIGN KEY ("playoff_ref_id")
  REFERENCES "cfbd"."game_playoff" ("cfbd_id");

ALTER TABLE "cfbd"."schedule_game"
  ADD CONSTRAINT "fk_schedule_game_broadcasts_ref_id_preview_section_pre_c0d5760e" FOREIGN KEY ("broadcasts_ref_id")
  REFERENCES "cfbd"."preview_section_preview_broadcast_array" ("cfbd_id");

ALTER TABLE "cfbd"."schedule_game"
  ADD CONSTRAINT "fk_schedule_game_odds_ref_id_preview_section_selected_odds" FOREIGN KEY ("odds_ref_id")
  REFERENCES "cfbd"."preview_section_selected_odds" ("cfbd_id");

ALTER TABLE "cfbd"."game_schedule"
  ADD CONSTRAINT "fk_game_schedule_window_ref_id_schedule_window" FOREIGN KEY ("window_ref_id")
  REFERENCES "cfbd"."schedule_window" ("cfbd_id");

ALTER TABLE "cfbd"."game_schedule"
  ADD CONSTRAINT "fk_game_schedule_following_window_ref_id_schedule_window" FOREIGN KEY ("following_window_ref_id")
  REFERENCES "cfbd"."schedule_window" ("cfbd_id");

ALTER TABLE "cfbd"."game_schedule_filters"
  ADD CONSTRAINT "fk_game_schedule_filters_parent_row_id_game_schedule" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_schedule" ("cfbd_id");

ALTER TABLE "cfbd"."game_preview_metadata"
  ADD CONSTRAINT "fk_game_preview_metadata_venue_ref_id_preview_venue" FOREIGN KEY ("venue_ref_id")
  REFERENCES "cfbd"."preview_venue" ("cfbd_id");

ALTER TABLE "cfbd"."game_preview_metadata"
  ADD CONSTRAINT "fk_game_preview_metadata_home_team_ref_id_preview_team_identity" FOREIGN KEY ("home_team_ref_id")
  REFERENCES "cfbd"."preview_team_identity" ("cfbd_id");

ALTER TABLE "cfbd"."game_preview_metadata"
  ADD CONSTRAINT "fk_game_preview_metadata_away_team_ref_id_preview_team_identity" FOREIGN KEY ("away_team_ref_id")
  REFERENCES "cfbd"."preview_team_identity" ("cfbd_id");

ALTER TABLE "cfbd"."game_preview_metadata"
  ADD CONSTRAINT "fk_game_preview_metadata_playoff_ref_id_game_playoff" FOREIGN KEY ("playoff_ref_id")
  REFERENCES "cfbd"."game_playoff" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_record_data"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_record_data_62dcffaf" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_team_season_overview_at_record" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_9066628f" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_team_season_overview_at_ratings" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_4c33a6fa" FOREIGN KEY ("srs_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_sp"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_87d91902" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_team_season_overview_at_ratings_data" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_sp"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_b75573ad" FOREIGN KEY ("special_teams_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_sp"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_558cb031" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_sp"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_93ece66c" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_sp"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_0fe5cb87" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_core"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_f64efb50" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_team_season_overview_at_ratings_data" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_core"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_f1a70d92" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_core"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_a89e57d2" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_core"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_42fbd603" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_b61824e3" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_team_season_overview_at_ratings_data" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_efe0e16c" FOREIGN KEY ("special_teams_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_1881bb35" FOREIGN KEY ("defense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_6f2855d2" FOREIGN KEY ("offense_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi"
  ADD CONSTRAINT "fk_preview_section_team_season_overview_at_ratings_dat_dee58681" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."team_season_ranked_rating" ("cfbd_id");

ALTER TABLE "cfbd"."preview_team_statistics"
  ADD CONSTRAINT "fk_preview_team_statistics_stat_rankings_ref_id_team_s_bce7de62" FOREIGN KEY ("stat_rankings_ref_id")
  REFERENCES "cfbd"."team_season_stat_rankings" ("cfbd_id");

ALTER TABLE "cfbd"."preview_team_statistics"
  ADD CONSTRAINT "fk_preview_team_statistics_advanced_ref_id_team_season_6c5276b2" FOREIGN KEY ("advanced_ref_id")
  REFERENCES "cfbd"."team_season_advanced_stats" ("cfbd_id");

ALTER TABLE "cfbd"."preview_team_statistics"
  ADD CONSTRAINT "fk_preview_team_statistics_passing_ref_id_team_passing_season" FOREIGN KEY ("passing_ref_id")
  REFERENCES "cfbd"."team_passing_season" ("cfbd_id");

ALTER TABLE "cfbd"."preview_team_statistics"
  ADD CONSTRAINT "fk_preview_team_statistics_rushing_ref_id_team_rushing_season" FOREIGN KEY ("rushing_ref_id")
  REFERENCES "cfbd"."team_rushing_season" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_preview_team_statistics"
  ADD CONSTRAINT "fk_preview_section_preview_team_statistics_data_ref_id_4e712094" FOREIGN KEY ("data_ref_id")
  REFERENCES "cfbd"."preview_team_statistics" ("cfbd_id");

ALTER TABLE "cfbd"."preview_key_players"
  ADD CONSTRAINT "fk_preview_key_players_ppa_ref_id_player_source_availability" FOREIGN KEY ("ppa_ref_id")
  REFERENCES "cfbd"."player_source_availability" ("cfbd_id");

ALTER TABLE "cfbd"."preview_key_players"
  ADD CONSTRAINT "fk_preview_key_players_usage_ref_id_player_source_availability" FOREIGN KEY ("usage_ref_id")
  REFERENCES "cfbd"."player_source_availability" ("cfbd_id");

ALTER TABLE "cfbd"."preview_key_players"
  ADD CONSTRAINT "fk_preview_key_players_passing_ref_id_preview_section__3d89afb8" FOREIGN KEY ("passing_ref_id")
  REFERENCES "cfbd"."preview_section_preview_key_player_array" ("cfbd_id");

ALTER TABLE "cfbd"."preview_key_players"
  ADD CONSTRAINT "fk_preview_key_players_rushing_ref_id_preview_section__e1dc5e02" FOREIGN KEY ("rushing_ref_id")
  REFERENCES "cfbd"."preview_section_preview_key_player_array" ("cfbd_id");

ALTER TABLE "cfbd"."preview_key_players"
  ADD CONSTRAINT "fk_preview_key_players_receiving_ref_id_preview_sectio_6847f124" FOREIGN KEY ("receiving_ref_id")
  REFERENCES "cfbd"."preview_section_preview_key_player_array" ("cfbd_id");

ALTER TABLE "cfbd"."recent_result"
  ADD CONSTRAINT "fk_recent_result_venue_ref_id_preview_venue" FOREIGN KEY ("venue_ref_id")
  REFERENCES "cfbd"."preview_venue" ("cfbd_id");

ALTER TABLE "cfbd"."recent_result_opponent"
  ADD CONSTRAINT "fk_recent_result_opponent_parent_row_id_recent_result" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."recent_result" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_team"
  ADD CONSTRAINT "fk_free_preview_team_record_ref_id_preview_section_tea_623cefe0" FOREIGN KEY ("record_ref_id")
  REFERENCES "cfbd"."preview_section_team_season_overview_at_record" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_team"
  ADD CONSTRAINT "fk_free_preview_team_ratings_ref_id_preview_section_te_18a53e5c" FOREIGN KEY ("ratings_ref_id")
  REFERENCES "cfbd"."preview_section_team_season_overview_at_ratings" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_team"
  ADD CONSTRAINT "fk_free_preview_team_statistics_ref_id_preview_section_74f5b71b" FOREIGN KEY ("statistics_ref_id")
  REFERENCES "cfbd"."preview_section_preview_team_statistics" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_team"
  ADD CONSTRAINT "fk_free_preview_team_key_players_ref_id_preview_key_players" FOREIGN KEY ("key_players_ref_id")
  REFERENCES "cfbd"."preview_key_players" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_team"
  ADD CONSTRAINT "fk_free_preview_team_recent_results_ref_id_preview_sec_74ff5db7" FOREIGN KEY ("recent_results_ref_id")
  REFERENCES "cfbd"."preview_section_recent_result_array" ("cfbd_id");

ALTER TABLE "cfbd"."series_meeting"
  ADD CONSTRAINT "fk_series_meeting_venue_ref_id_preview_venue" FOREIGN KEY ("venue_ref_id")
  REFERENCES "cfbd"."preview_venue" ("cfbd_id");

ALTER TABLE "cfbd"."series_history"
  ADD CONSTRAINT "fk_series_history_latest_meeting_ref_id_series_meeting" FOREIGN KEY ("latest_meeting_ref_id")
  REFERENCES "cfbd"."series_meeting" ("cfbd_id");

ALTER TABLE "cfbd"."series_history_streak"
  ADD CONSTRAINT "fk_series_history_streak_parent_row_id_series_history" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."series_history" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_series_history"
  ADD CONSTRAINT "fk_preview_section_series_history_data_ref_id_series_history" FOREIGN KEY ("data_ref_id")
  REFERENCES "cfbd"."series_history" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_analysis"
  ADD CONSTRAINT "fk_free_preview_analysis_broadcasts_ref_id_preview_sec_bd48f979" FOREIGN KEY ("broadcasts_ref_id")
  REFERENCES "cfbd"."preview_section_preview_broadcast_array" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_analysis"
  ADD CONSTRAINT "fk_free_preview_analysis_odds_ref_id_preview_section_s_4bf681c4" FOREIGN KEY ("odds_ref_id")
  REFERENCES "cfbd"."preview_section_selected_odds" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_analysis"
  ADD CONSTRAINT "fk_free_preview_analysis_home_ref_id_free_preview_team" FOREIGN KEY ("home_ref_id")
  REFERENCES "cfbd"."free_preview_team" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_analysis"
  ADD CONSTRAINT "fk_free_preview_analysis_away_ref_id_free_preview_team" FOREIGN KEY ("away_ref_id")
  REFERENCES "cfbd"."free_preview_team" ("cfbd_id");

ALTER TABLE "cfbd"."free_preview_analysis"
  ADD CONSTRAINT "fk_free_preview_analysis_series_ref_id_preview_section_afa8f86f" FOREIGN KEY ("series_ref_id")
  REFERENCES "cfbd"."preview_section_series_history" ("cfbd_id");

ALTER TABLE "cfbd"."game_preview"
  ADD CONSTRAINT "fk_game_preview_game_ref_id_game_preview_metadata" FOREIGN KEY ("game_ref_id")
  REFERENCES "cfbd"."game_preview_metadata" ("cfbd_id");

ALTER TABLE "cfbd"."game_preview"
  ADD CONSTRAINT "fk_game_preview_analysis_ref_id_free_preview_analysis" FOREIGN KEY ("analysis_ref_id")
  REFERENCES "cfbd"."free_preview_analysis" ("cfbd_id");

ALTER TABLE "cfbd"."preview_adjusted_team_metrics"
  ADD CONSTRAINT "fk_preview_adjusted_team_metrics_metrics_ref_id_adjust_04754fe3" FOREIGN KEY ("metrics_ref_id")
  REFERENCES "cfbd"."adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."preview_section_preview_adjusted_team_metrics"
  ADD CONSTRAINT "fk_preview_section_preview_adjusted_team_metrics_data__c28ead70" FOREIGN KEY ("data_ref_id")
  REFERENCES "cfbd"."preview_adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_preview_team"
  ADD CONSTRAINT "fk_adjusted_preview_team_team_metrics_ref_id_preview_s_17bca6e4" FOREIGN KEY ("team_metrics_ref_id")
  REFERENCES "cfbd"."preview_section_preview_adjusted_team_metrics" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_preview_team"
  ADD CONSTRAINT "fk_adjusted_preview_team_passing_ref_id_preview_sectio_fefc9977" FOREIGN KEY ("passing_ref_id")
  REFERENCES "cfbd"."preview_section_preview_player_wepa_array" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_preview_team"
  ADD CONSTRAINT "fk_adjusted_preview_team_rushing_ref_id_preview_sectio_998dfabe" FOREIGN KEY ("rushing_ref_id")
  REFERENCES "cfbd"."preview_section_preview_player_wepa_array" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_preview_team"
  ADD CONSTRAINT "fk_adjusted_preview_team_kicking_ref_id_preview_sectio_106f4701" FOREIGN KEY ("kicking_ref_id")
  REFERENCES "cfbd"."preview_section_preview_kicker_paar_array" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_preview_analysis"
  ADD CONSTRAINT "fk_adjusted_preview_analysis_home_ref_id_adjusted_preview_team" FOREIGN KEY ("home_ref_id")
  REFERENCES "cfbd"."adjusted_preview_team" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_preview_analysis"
  ADD CONSTRAINT "fk_adjusted_preview_analysis_away_ref_id_adjusted_preview_team" FOREIGN KEY ("away_ref_id")
  REFERENCES "cfbd"."adjusted_preview_team" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_game_preview"
  ADD CONSTRAINT "fk_adjusted_game_preview_game_ref_id_game_preview_metadata" FOREIGN KEY ("game_ref_id")
  REFERENCES "cfbd"."game_preview_metadata" ("cfbd_id");

ALTER TABLE "cfbd"."adjusted_game_preview"
  ADD CONSTRAINT "fk_adjusted_game_preview_analysis_ref_id_adjusted_prev_6ead125e" FOREIGN KEY ("analysis_ref_id")
  REFERENCES "cfbd"."adjusted_preview_analysis" ("cfbd_id");

ALTER TABLE "cfbd"."team_records"
  ADD CONSTRAINT "fk_team_records_total_ref_id_team_record" FOREIGN KEY ("total_ref_id")
  REFERENCES "cfbd"."team_record" ("cfbd_id");

ALTER TABLE "cfbd"."team_records"
  ADD CONSTRAINT "fk_team_records_conference_games_ref_id_team_record" FOREIGN KEY ("conference_games_ref_id")
  REFERENCES "cfbd"."team_record" ("cfbd_id");

ALTER TABLE "cfbd"."team_records"
  ADD CONSTRAINT "fk_team_records_home_games_ref_id_team_record" FOREIGN KEY ("home_games_ref_id")
  REFERENCES "cfbd"."team_record" ("cfbd_id");

ALTER TABLE "cfbd"."team_records"
  ADD CONSTRAINT "fk_team_records_away_games_ref_id_team_record" FOREIGN KEY ("away_games_ref_id")
  REFERENCES "cfbd"."team_record" ("cfbd_id");

ALTER TABLE "cfbd"."team_records"
  ADD CONSTRAINT "fk_team_records_neutral_site_games_ref_id_team_record" FOREIGN KEY ("neutral_site_games_ref_id")
  REFERENCES "cfbd"."team_record" ("cfbd_id");

ALTER TABLE "cfbd"."team_records"
  ADD CONSTRAINT "fk_team_records_regular_season_ref_id_team_record" FOREIGN KEY ("regular_season_ref_id")
  REFERENCES "cfbd"."team_record" ("cfbd_id");

ALTER TABLE "cfbd"."team_records"
  ADD CONSTRAINT "fk_team_records_postseason_ref_id_team_record" FOREIGN KEY ("postseason_ref_id")
  REFERENCES "cfbd"."team_record" ("cfbd_id");

ALTER TABLE "cfbd"."scoreboard_game_venue"
  ADD CONSTRAINT "fk_scoreboard_game_venue_parent_row_id_scoreboard_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."scoreboard_game" ("cfbd_id");

ALTER TABLE "cfbd"."scoreboard_game_home_team"
  ADD CONSTRAINT "fk_scoreboard_game_home_team_parent_row_id_scoreboard_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."scoreboard_game" ("cfbd_id");

ALTER TABLE "cfbd"."scoreboard_game_home_team_line_scores"
  ADD CONSTRAINT "fk_scoreboard_game_home_team_line_scores_parent_row_id_3fe3fe31" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."scoreboard_game_home_team" ("cfbd_id");

ALTER TABLE "cfbd"."scoreboard_game_away_team"
  ADD CONSTRAINT "fk_scoreboard_game_away_team_parent_row_id_scoreboard_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."scoreboard_game" ("cfbd_id");

ALTER TABLE "cfbd"."scoreboard_game_away_team_line_scores"
  ADD CONSTRAINT "fk_scoreboard_game_away_team_line_scores_parent_row_id_26fc0055" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."scoreboard_game_away_team" ("cfbd_id");

ALTER TABLE "cfbd"."scoreboard_game_weather"
  ADD CONSTRAINT "fk_scoreboard_game_weather_parent_row_id_scoreboard_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."scoreboard_game" ("cfbd_id");

ALTER TABLE "cfbd"."scoreboard_game_betting"
  ADD CONSTRAINT "fk_scoreboard_game_betting_parent_row_id_scoreboard_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."scoreboard_game" ("cfbd_id");

ALTER TABLE "cfbd"."drive_start_time"
  ADD CONSTRAINT "fk_drive_start_time_parent_row_id_drive" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."drive" ("cfbd_id");

ALTER TABLE "cfbd"."drive_end_time"
  ADD CONSTRAINT "fk_drive_end_time_parent_row_id_drive" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."drive" ("cfbd_id");

ALTER TABLE "cfbd"."drive_elapsed"
  ADD CONSTRAINT "fk_drive_elapsed_parent_row_id_drive" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."drive" ("cfbd_id");

ALTER TABLE "cfbd"."draft_pick_hometown_info"
  ADD CONSTRAINT "fk_draft_pick_hometown_info_parent_row_id_draft_pick" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."draft_pick" ("cfbd_id");

ALTER TABLE "cfbd"."coach_profile"
  ADD CONSTRAINT "fk_coach_profile_current_team_ref_id_coach_season_team_fbc77b5c" FOREIGN KEY ("current_team_ref_id")
  REFERENCES "cfbd"."coach_season_team_reference" ("cfbd_id");

ALTER TABLE "cfbd"."coach_profile"
  ADD CONSTRAINT "fk_coach_profile_career_ref_id_coach_career" FOREIGN KEY ("career_ref_id")
  REFERENCES "cfbd"."coach_career" ("cfbd_id");

ALTER TABLE "cfbd"."coach_profile"
  ADD CONSTRAINT "fk_coach_profile_alma_mater_ref_id_coach_alma_mater" FOREIGN KEY ("alma_mater_ref_id")
  REFERENCES "cfbd"."coach_alma_mater" ("cfbd_id");

ALTER TABLE "cfbd"."coach_rating_context_year_over_year"
  ADD CONSTRAINT "fk_coach_rating_context_year_over_year_parent_row_id_c_3468dd7e" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."coach_rating_context" ("cfbd_id");

ALTER TABLE "cfbd"."coach_record_splits"
  ADD CONSTRAINT "fk_coach_record_splits_conference_ref_id_coach_record" FOREIGN KEY ("conference_ref_id")
  REFERENCES "cfbd"."coach_record" ("cfbd_id");

ALTER TABLE "cfbd"."coach_record_splits"
  ADD CONSTRAINT "fk_coach_record_splits_postseason_ref_id_coach_record" FOREIGN KEY ("postseason_ref_id")
  REFERENCES "cfbd"."coach_record" ("cfbd_id");

ALTER TABLE "cfbd"."coach_record_splits"
  ADD CONSTRAINT "fk_coach_record_splits_home_ref_id_coach_record" FOREIGN KEY ("home_ref_id")
  REFERENCES "cfbd"."coach_record" ("cfbd_id");

ALTER TABLE "cfbd"."coach_record_splits"
  ADD CONSTRAINT "fk_coach_record_splits_away_ref_id_coach_record" FOREIGN KEY ("away_ref_id")
  REFERENCES "cfbd"."coach_record" ("cfbd_id");

ALTER TABLE "cfbd"."coach_record_splits"
  ADD CONSTRAINT "fk_coach_record_splits_neutral_ref_id_coach_record" FOREIGN KEY ("neutral_ref_id")
  REFERENCES "cfbd"."coach_record" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_coach_ref_id_coach_reference" FOREIGN KEY ("coach_ref_id")
  REFERENCES "cfbd"."coach_reference" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_team_ref_id_coach_season_team_11062762" FOREIGN KEY ("team_ref_id")
  REFERENCES "cfbd"."coach_season_team_reference" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_team_metrics_ref_id_coach_rat_f416ff0e" FOREIGN KEY ("team_metrics_ref_id")
  REFERENCES "cfbd"."coach_rating_context" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_recruiting_ref_id_coach_recru_3ec13b7f" FOREIGN KEY ("recruiting_ref_id")
  REFERENCES "cfbd"."coach_recruiting_context" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_poll_resume_ref_id_coach_poll_resume" FOREIGN KEY ("poll_resume_ref_id")
  REFERENCES "cfbd"."coach_poll_resume" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_record_splits_ref_id_coach_re_46c6659c" FOREIGN KEY ("record_splits_ref_id")
  REFERENCES "cfbd"."coach_record_splits" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_scoring_ref_id_coach_scoring" FOREIGN KEY ("scoring_ref_id")
  REFERENCES "cfbd"."coach_scoring" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_cfp_ref_id_coach_cfp_context" FOREIGN KEY ("cfp_ref_id")
  REFERENCES "cfbd"."coach_cfp_context" ("cfbd_id");

ALTER TABLE "cfbd"."detailed_coach_season"
  ADD CONSTRAINT "fk_detailed_coach_season_draft_following_season_ref_id_9057df6c" FOREIGN KEY ("draft_following_season_ref_id")
  REFERENCES "cfbd"."coach_draft_context" ("cfbd_id");

ALTER TABLE "cfbd"."coach_tenure"
  ADD CONSTRAINT "fk_coach_tenure_coach_ref_id_coach_reference" FOREIGN KEY ("coach_ref_id")
  REFERENCES "cfbd"."coach_reference" ("cfbd_id");

ALTER TABLE "cfbd"."coach_tenure"
  ADD CONSTRAINT "fk_coach_tenure_team_ref_id_coach_team_reference" FOREIGN KEY ("team_ref_id")
  REFERENCES "cfbd"."coach_team_reference" ("cfbd_id");

ALTER TABLE "cfbd"."coach_tenure"
  ADD CONSTRAINT "fk_coach_tenure_record_ref_id_coach_record" FOREIGN KEY ("record_ref_id")
  REFERENCES "cfbd"."coach_record" ("cfbd_id");

ALTER TABLE "cfbd"."team_ppa"
  ADD CONSTRAINT "fk_team_ppa_overall_ref_id_stats_by_quarter" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."team_ppa"
  ADD CONSTRAINT "fk_team_ppa_passing_ref_id_stats_by_quarter" FOREIGN KEY ("passing_ref_id")
  REFERENCES "cfbd"."stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."team_ppa"
  ADD CONSTRAINT "fk_team_ppa_rushing_ref_id_stats_by_quarter" FOREIGN KEY ("rushing_ref_id")
  REFERENCES "cfbd"."stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."team_success_rates"
  ADD CONSTRAINT "fk_team_success_rates_overall_ref_id_stats_by_quarter" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."team_success_rates"
  ADD CONSTRAINT "fk_team_success_rates_standard_downs_ref_id_stats_by_quarter" FOREIGN KEY ("standard_downs_ref_id")
  REFERENCES "cfbd"."stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."team_success_rates"
  ADD CONSTRAINT "fk_team_success_rates_passing_downs_ref_id_stats_by_quarter" FOREIGN KEY ("passing_downs_ref_id")
  REFERENCES "cfbd"."stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."team_explosiveness"
  ADD CONSTRAINT "fk_team_explosiveness_overall_ref_id_stats_by_quarter" FOREIGN KEY ("overall_ref_id")
  REFERENCES "cfbd"."stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."player_ppa"
  ADD CONSTRAINT "fk_player_ppa_average_ref_id_player_stats_by_quarter" FOREIGN KEY ("average_ref_id")
  REFERENCES "cfbd"."player_stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."player_ppa"
  ADD CONSTRAINT "fk_player_ppa_cumulative_ref_id_player_stats_by_quarter" FOREIGN KEY ("cumulative_ref_id")
  REFERENCES "cfbd"."player_stats_by_quarter" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_box_score_game_info"
  ADD CONSTRAINT "fk_advanced_box_score_game_info_parent_row_id_advanced_1f77a89a" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_box_score_teams"
  ADD CONSTRAINT "fk_advanced_box_score_teams_parent_row_id_advanced_box_score" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score" ("cfbd_id");

ALTER TABLE "cfbd"."advanced_box_score_players"
  ADD CONSTRAINT "fk_advanced_box_score_players_parent_row_id_advanced_box_score" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score" ("cfbd_id");

ALTER TABLE "cfbd"."link_team_season_overview_players_usage"
  ADD CONSTRAINT "fk_link_team_season_overview_players_usage_parent_row__ab27cd8b" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview_players" ("cfbd_id");

ALTER TABLE "cfbd"."link_team_season_overview_players_usage"
  ADD CONSTRAINT "fk_link_team_season_overview_players_usage_target_row__8c41d5a2" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_season_player_usage" ("cfbd_id");

ALTER TABLE "cfbd"."link_team_season_overview_players_ppa"
  ADD CONSTRAINT "fk_link_team_season_overview_players_ppa_parent_row_id_14ee5ba0" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."team_season_overview_players" ("cfbd_id");

ALTER TABLE "cfbd"."link_team_season_overview_players_ppa"
  ADD CONSTRAINT "fk_link_team_season_overview_players_ppa_target_row_id_e298d7da" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_season_player_ppa" ("cfbd_id");

ALTER TABLE "cfbd"."link_matchup_games"
  ADD CONSTRAINT "fk_link_matchup_games_parent_row_id_matchup" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."matchup" ("cfbd_id");

ALTER TABLE "cfbd"."link_matchup_games"
  ADD CONSTRAINT "fk_link_matchup_games_target_row_id_matchup_game" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."matchup_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_poll_ranks"
  ADD CONSTRAINT "fk_link_poll_ranks_parent_row_id_poll" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."poll" ("cfbd_id");

ALTER TABLE "cfbd"."link_poll_ranks"
  ADD CONSTRAINT "fk_link_poll_ranks_target_row_id_poll_rank" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."poll_rank" ("cfbd_id");

ALTER TABLE "cfbd"."link_poll_week_polls"
  ADD CONSTRAINT "fk_link_poll_week_polls_parent_row_id_poll_week" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."poll_week" ("cfbd_id");

ALTER TABLE "cfbd"."link_poll_week_polls"
  ADD CONSTRAINT "fk_link_poll_week_polls_target_row_id_poll" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."poll" ("cfbd_id");

ALTER TABLE "cfbd"."link_playoff_matchup_slots"
  ADD CONSTRAINT "fk_link_playoff_matchup_slots_parent_row_id_playoff_matchup" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."playoff_matchup" ("cfbd_id");

ALTER TABLE "cfbd"."link_playoff_matchup_slots"
  ADD CONSTRAINT "fk_link_playoff_matchup_slots_target_row_id_playoff_ma_63ad6cfd" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."playoff_matchup_slot" ("cfbd_id");

ALTER TABLE "cfbd"."link_playoff_round_record_matchups"
  ADD CONSTRAINT "fk_link_playoff_round_record_matchups_parent_row_id_pl_e54baee0" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."playoff_round_record" ("cfbd_id");

ALTER TABLE "cfbd"."link_playoff_round_record_matchups"
  ADD CONSTRAINT "fk_link_playoff_round_record_matchups_target_row_id_pl_f724193e" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."playoff_matchup" ("cfbd_id");

ALTER TABLE "cfbd"."link_cfp_playoff_participants"
  ADD CONSTRAINT "fk_link_cfp_playoff_participants_parent_row_id_cfp_playoff" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."cfp_playoff" ("cfbd_id");

ALTER TABLE "cfbd"."link_cfp_playoff_participants"
  ADD CONSTRAINT "fk_link_cfp_playoff_participants_target_row_id_playoff_2b830a49" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."playoff_participant" ("cfbd_id");

ALTER TABLE "cfbd"."link_cfp_playoff_rounds"
  ADD CONSTRAINT "fk_link_cfp_playoff_rounds_parent_row_id_cfp_playoff" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."cfp_playoff" ("cfbd_id");

ALTER TABLE "cfbd"."link_cfp_playoff_rounds"
  ADD CONSTRAINT "fk_link_cfp_playoff_rounds_target_row_id_playoff_round_record" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."playoff_round_record" ("cfbd_id");

ALTER TABLE "cfbd"."link_player_search_result_team_stints"
  ADD CONSTRAINT "fk_link_player_search_result_team_stints_parent_row_id_392ba39d" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_search_result" ("cfbd_id");

ALTER TABLE "cfbd"."link_player_search_result_team_stints"
  ADD CONSTRAINT "fk_link_player_search_result_team_stints_target_row_id_0d522757" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."player_search_team_stint" ("cfbd_id");

ALTER TABLE "cfbd"."link_player_season_overview_category_stats"
  ADD CONSTRAINT "fk_link_player_season_overview_category_stats_parent_r_445dcb09" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_overview_category" ("cfbd_id");

ALTER TABLE "cfbd"."link_player_season_overview_category_stats"
  ADD CONSTRAINT "fk_link_player_season_overview_category_stats_target_r_507803a5" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."player_season_overview_stat" ("cfbd_id");

ALTER TABLE "cfbd"."link_player_season_overview_box_score_stats_categories"
  ADD CONSTRAINT "fk_link_player_season_overview_box_score_stats_categor_ddc2849f" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."player_season_overview_box_score_stats" ("cfbd_id");

ALTER TABLE "cfbd"."link_player_season_overview_box_score_stats_categories"
  ADD CONSTRAINT "fk_link_player_season_overview_box_score_stats_categor_d7fcaea9" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."player_season_overview_category" ("cfbd_id");

ALTER TABLE "cfbd"."link_live_game_drive_plays"
  ADD CONSTRAINT "fk_link_live_game_drive_plays_parent_row_id_live_game_drive" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."live_game_drive" ("cfbd_id");

ALTER TABLE "cfbd"."link_live_game_drive_plays"
  ADD CONSTRAINT "fk_link_live_game_drive_plays_target_row_id_live_game_play" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."live_game_play" ("cfbd_id");

ALTER TABLE "cfbd"."link_live_game_teams"
  ADD CONSTRAINT "fk_link_live_game_teams_parent_row_id_live_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."live_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_live_game_teams"
  ADD CONSTRAINT "fk_link_live_game_teams_target_row_id_live_game_team" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."live_game_team" ("cfbd_id");

ALTER TABLE "cfbd"."link_live_game_drives"
  ADD CONSTRAINT "fk_link_live_game_drives_parent_row_id_live_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."live_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_live_game_drives"
  ADD CONSTRAINT "fk_link_live_game_drives_target_row_id_live_game_drive" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."live_game_drive" ("cfbd_id");

ALTER TABLE "cfbd"."link_betting_game_lines"
  ADD CONSTRAINT "fk_link_betting_game_lines_parent_row_id_betting_game" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."betting_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_betting_game_lines"
  ADD CONSTRAINT "fk_link_betting_game_lines_target_row_id_game_line" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."game_line" ("cfbd_id");

ALTER TABLE "cfbd"."link_user_usage_top_endpoints"
  ADD CONSTRAINT "fk_link_user_usage_top_endpoints_parent_row_id_user_usage" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."user_usage" ("cfbd_id");

ALTER TABLE "cfbd"."link_user_usage_top_endpoints"
  ADD CONSTRAINT "fk_link_user_usage_top_endpoints_target_row_id_user_us_de3111b0" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."user_usage_endpoint" ("cfbd_id");

ALTER TABLE "cfbd"."link_user_usage_recent_requests"
  ADD CONSTRAINT "fk_link_user_usage_recent_requests_parent_row_id_user_usage" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."user_usage" ("cfbd_id");

ALTER TABLE "cfbd"."link_user_usage_recent_requests"
  ADD CONSTRAINT "fk_link_user_usage_recent_requests_target_row_id_user__96f57555" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."user_usage_recent_request" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_team_stats_team_stats"
  ADD CONSTRAINT "fk_link_game_team_stats_team_stats_parent_row_id_game__3b9e0597" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_team_stats_team" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_team_stats_team_stats"
  ADD CONSTRAINT "fk_link_game_team_stats_team_stats_target_row_id_game__fe6485bf" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."game_team_stats_team_stat" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_team_stats_teams"
  ADD CONSTRAINT "fk_link_game_team_stats_teams_parent_row_id_game_team_stats" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_team_stats" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_team_stats_teams"
  ADD CONSTRAINT "fk_link_game_team_stats_teams_target_row_id_game_team__3c20ffaf" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."game_team_stats_team" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stat_types_athletes"
  ADD CONSTRAINT "fk_link_game_player_stat_types_athletes_parent_row_id__9c8b4394" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_player_stat_types" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stat_types_athletes"
  ADD CONSTRAINT "fk_link_game_player_stat_types_athletes_target_row_id__b5ee1e36" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."game_player_stat_player" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stat_categories_types"
  ADD CONSTRAINT "fk_link_game_player_stat_categories_types_parent_row_i_9fa5a891" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_player_stat_categories" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stat_categories_types"
  ADD CONSTRAINT "fk_link_game_player_stat_categories_types_target_row_i_38d2ea15" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."game_player_stat_types" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stats_team_categories"
  ADD CONSTRAINT "fk_link_game_player_stats_team_categories_parent_row_i_d451e2d2" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_player_stats_team" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stats_team_categories"
  ADD CONSTRAINT "fk_link_game_player_stats_team_categories_target_row_i_48d7c875" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."game_player_stat_categories" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stats_teams"
  ADD CONSTRAINT "fk_link_game_player_stats_teams_parent_row_id_game_player_stats" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_player_stats" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_player_stats_teams"
  ADD CONSTRAINT "fk_link_game_player_stats_teams_target_row_id_game_pla_1a8c21b0" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."game_player_stats_team" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_broadcast_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_broadcast_array_data_p_3ef8f399" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_preview_broadcast_array" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_broadcast_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_broadcast_array_data_t_5bdbc75e" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."preview_broadcast" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_schedule_games"
  ADD CONSTRAINT "fk_link_game_schedule_games_parent_row_id_game_schedule" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."game_schedule" ("cfbd_id");

ALTER TABLE "cfbd"."link_game_schedule_games"
  ADD CONSTRAINT "fk_link_game_schedule_games_target_row_id_schedule_game" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."schedule_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_key_player_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_key_player_array_data__a62363de" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_preview_key_player_array" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_key_player_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_key_player_array_data__5e73af8b" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."preview_key_player" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_recent_result_array_data"
  ADD CONSTRAINT "fk_link_preview_section_recent_result_array_data_paren_107e47db" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_recent_result_array" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_recent_result_array_data"
  ADD CONSTRAINT "fk_link_preview_section_recent_result_array_data_targe_276ec3fd" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."recent_result" ("cfbd_id");

ALTER TABLE "cfbd"."link_series_history_recent_meetings"
  ADD CONSTRAINT "fk_link_series_history_recent_meetings_parent_row_id_s_c290bf67" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."series_history" ("cfbd_id");

ALTER TABLE "cfbd"."link_series_history_recent_meetings"
  ADD CONSTRAINT "fk_link_series_history_recent_meetings_target_row_id_s_5d0b8b73" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."series_meeting" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_player_wepa_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_player_wepa_array_data_69584d07" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_preview_player_wepa_array" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_player_wepa_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_player_wepa_array_data_f99cac73" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."preview_player_wepa" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_kicker_paar_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_kicker_paar_array_data_71038621" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."preview_section_preview_kicker_paar_array" ("cfbd_id");

ALTER TABLE "cfbd"."link_preview_section_preview_kicker_paar_array_data"
  ADD CONSTRAINT "fk_link_preview_section_preview_kicker_paar_array_data_3a5a4218" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."preview_kicker_paar" ("cfbd_id");

ALTER TABLE "cfbd"."link_coach_seasons"
  ADD CONSTRAINT "fk_link_coach_seasons_parent_row_id_coach" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."coach" ("cfbd_id");

ALTER TABLE "cfbd"."link_coach_seasons"
  ADD CONSTRAINT "fk_link_coach_seasons_target_row_id_coach_season" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."coach_season" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_rushing_advanced"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_rushing_advanced_pare_88aa3c7a" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_rushing_advanced"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_rushing_advanced_targ_d4ed09a7" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_rushing_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_passing"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_passing_parent_row_id_5bf93301" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_passing"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_passing_target_row_id_621624ef" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_passing_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_field_position"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_field_position_parent_c9f26dd2" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_field_position"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_field_position_target_fe28a4a5" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_field_position" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_scoring_opportunities"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_scoring_opportunities_fe9202d7" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_scoring_opportunities"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_scoring_opportunities_ea571cd0" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_scoring_opportunities" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_havoc"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_havoc_parent_row_id_a_04ff94d7" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_havoc"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_havoc_target_row_id_team_havoc" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_havoc" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_rushing"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_rushing_parent_row_id_5cffdcf4" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_rushing"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_rushing_target_row_id_6de7599a" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_rushing_stats" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_explosiveness"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_explosiveness_parent__1749c188" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_explosiveness"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_explosiveness_target__30e30a3d" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_explosiveness" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_success_rates"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_success_rates_parent__80bfe4e8" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_success_rates"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_success_rates_target__47f0470b" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_success_rates" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_cumulative_ppa"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_cumulative_ppa_parent_910a3ad4" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_cumulative_ppa"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_cumulative_ppa_target_37a2e511" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_ppa" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_ppa"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_ppa_parent_row_id_adv_4589ebcb" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_teams" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_teams_ppa"
  ADD CONSTRAINT "fk_link_advanced_box_score_teams_ppa_target_row_id_team_ppa" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."team_ppa" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_ppa"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_ppa_parent_row_id_a_0d6fb5c9" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_players" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_ppa"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_ppa_target_row_id_player_ppa" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."player_ppa" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_usage"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_usage_parent_row_id_3d7c3373" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_players" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_usage"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_usage_target_row_id_83a6fa19" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."player_game_usage" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_rushing"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_rushing_parent_row__363bf9d8" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_players" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_rushing"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_rushing_target_row__e0e613e0" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."player_rushing_game" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_passing"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_passing_parent_row__b486ff42" FOREIGN KEY ("parent_row_id")
  REFERENCES "cfbd"."advanced_box_score_players" ("cfbd_id");

ALTER TABLE "cfbd"."link_advanced_box_score_players_passing"
  ADD CONSTRAINT "fk_link_advanced_box_score_players_passing_target_row__331ef2a2" FOREIGN KEY ("target_row_id")
  REFERENCES "cfbd"."player_passing_game" ("cfbd_id");

ALTER TABLE "cfbd"."player_weighted_epa"
  ADD CONSTRAINT "fk_player_weighted_epa_athlete_id_player" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."kicker_paar"
  ADD CONSTRAINT "fk_kicker_paar_athlete_id_player" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_stat"
  ADD CONSTRAINT "fk_player_stat_player_id_player" FOREIGN KEY ("player_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."rushing_play"
  ADD CONSTRAINT "fk_rushing_play_rusher_id_player" FOREIGN KEY ("rusher_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_rushing_season"
  ADD CONSTRAINT "fk_player_rushing_season_player_id_player" FOREIGN KEY ("player_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_rushing_game"
  ADD CONSTRAINT "fk_player_rushing_game_player_id_player" FOREIGN KEY ("player_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."recruit"
  ADD CONSTRAINT "fk_recruit_athlete_id_player" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."punting_play"
  ADD CONSTRAINT "fk_punting_play_punter_id_player" FOREIGN KEY ("punter_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."punting_play"
  ADD CONSTRAINT "fk_punting_play_receiver_id_player" FOREIGN KEY ("receiver_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."punting_play"
  ADD CONSTRAINT "fk_punting_play_returner_id_player" FOREIGN KEY ("returner_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."punting_play"
  ADD CONSTRAINT "fk_punting_play_blocker_id_player" FOREIGN KEY ("blocker_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_punting_season"
  ADD CONSTRAINT "fk_player_punting_season_player_id_player" FOREIGN KEY ("player_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_punting_game"
  ADD CONSTRAINT "fk_player_punting_game_player_id_player" FOREIGN KEY ("player_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."play_stat"
  ADD CONSTRAINT "fk_play_stat_athlete_id_player" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."passing_play"
  ADD CONSTRAINT "fk_passing_play_passer_id_player" FOREIGN KEY ("passer_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."passing_play"
  ADD CONSTRAINT "fk_passing_play_target_id_player" FOREIGN KEY ("target_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_passing_season"
  ADD CONSTRAINT "fk_player_passing_season_player_id_player" FOREIGN KEY ("player_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_passing_game"
  ADD CONSTRAINT "fk_player_passing_game_player_id_player" FOREIGN KEY ("player_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."selected_odds"
  ADD CONSTRAINT "fk_selected_odds_provider_id_provider" FOREIGN KEY ("provider_id")
  REFERENCES "cfbd"."provider" ("provider_id");

ALTER TABLE "cfbd"."preview_key_player"
  ADD CONSTRAINT "fk_preview_key_player_athlete_id_player" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."pick_player_weighted_epa_exclude_keyof_player_weighted_epa_plays"
  ADD CONSTRAINT "fk_pick_player_weighted_epa_exclude_keyof_player_weigh_c0ef3b3e" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."preview_player_wepa"
  ADD CONSTRAINT "fk_preview_player_wepa_athlete_id_player" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."pick_kicker_paar_exclude_keyof_kicker_paar_attempts"
  ADD CONSTRAINT "fk_pick_kicker_paar_exclude_keyof_kicker_paar_attempts_df493efa" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."preview_kicker_paar"
  ADD CONSTRAINT "fk_preview_kicker_paar_athlete_id_player" FOREIGN KEY ("athlete_id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."draft_pick"
  ADD CONSTRAINT "fk_draft_pick_nfl_team_id_nfl_team" FOREIGN KEY ("nfl_team_id")
  REFERENCES "cfbd"."nfl_team" ("nfl_team_id");

ALTER TABLE "cfbd"."coach_profile"
  ADD CONSTRAINT "fk_coach_profile_wikidata_id_wikidata_entity" FOREIGN KEY ("wikidata_id")
  REFERENCES "cfbd"."wikidata_entity" ("wikidata_id");

ALTER TABLE "cfbd"."team_season_player_ppa"
  ADD CONSTRAINT "fk_team_season_player_ppa_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."team_season_player_usage"
  ADD CONSTRAINT "fk_team_season_player_usage_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."roster_player"
  ADD CONSTRAINT "fk_roster_player_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_season_success_rate"
  ADD CONSTRAINT "fk_player_season_success_rate_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_game_success_rate"
  ADD CONSTRAINT "fk_player_game_success_rate_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_search_result"
  ADD CONSTRAINT "fk_player_search_result_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_usage"
  ADD CONSTRAINT "fk_player_usage_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_season_overview"
  ADD CONSTRAINT "fk_player_season_overview_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_game_predicted_points_added"
  ADD CONSTRAINT "fk_player_game_predicted_points_added_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."player_season_predicted_points_added"
  ADD CONSTRAINT "fk_player_season_predicted_points_added_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

ALTER TABLE "cfbd"."game_player_stat_player"
  ADD CONSTRAINT "fk_game_player_stat_player_id_player" FOREIGN KEY ("id")
  REFERENCES "cfbd"."player" ("id");

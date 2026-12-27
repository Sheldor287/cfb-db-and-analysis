CREATE SCHEMA IF NOT EXISTS "cfbd";

-- Source: AdjustedGamePreview
CREATE TABLE "cfbd"."adjusted_game_preview" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "game_ref_id" BIGINT NOT NULL,
  "availability" TEXT NOT NULL,
  "reason" TEXT,
  "analysis_ref_id" BIGINT,
  CONSTRAINT "ck_adjusted_game_preview_availability_enum" CHECK ("availability" IN ('pregame', 'metadata_only')),
  CONSTRAINT "ck_adjusted_game_preview_reason_enum" CHECK ("reason" IN ('game_started', 'game_completed', 'kickoff_reached', 'kickoff_unknown', NULL))
);

-- Source: AdjustedPreviewAnalysis
CREATE TABLE "cfbd"."adjusted_preview_analysis" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "home_ref_id" BIGINT NOT NULL,
  "away_ref_id" BIGINT NOT NULL
);

-- Source: AdjustedPreviewTeam
CREATE TABLE "cfbd"."adjusted_preview_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "team_metrics_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL,
  "kicking_ref_id" BIGINT NOT NULL
);

-- Source: AdjustedTeamMetrics
CREATE TABLE "cfbd"."adjusted_team_metrics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "explosiveness_allowed" DOUBLE PRECISION NOT NULL
);

-- Source: AdjustedTeamMetrics.epa
CREATE TABLE "cfbd"."adjusted_team_metrics_epa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdjustedTeamMetrics.epaAllowed
CREATE TABLE "cfbd"."adjusted_team_metrics_epa_allowed" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdjustedTeamMetrics.rushing
CREATE TABLE "cfbd"."adjusted_team_metrics_rushing" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "highlight_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdjustedTeamMetrics.rushingAllowed
CREATE TABLE "cfbd"."adjusted_team_metrics_rushing_allowed" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "highlight_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdjustedTeamMetrics.successRate
CREATE TABLE "cfbd"."adjusted_team_metrics_success_rate" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION NOT NULL,
  "standard_downs" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdjustedTeamMetrics.successRateAllowed
CREATE TABLE "cfbd"."adjusted_team_metrics_success_rate_allowed" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION NOT NULL,
  "standard_downs" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedBoxScore
CREATE TABLE "cfbd"."advanced_box_score" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY
);

-- Source: AdvancedBoxScoreError
CREATE TABLE "cfbd"."advanced_box_score_error" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "message" TEXT NOT NULL
);

-- Source: AdvancedBoxScore.gameInfo
CREATE TABLE "cfbd"."advanced_box_score_game_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "excitement" DOUBLE PRECISION NOT NULL,
  "home_winner" BOOLEAN NOT NULL,
  "away_win_prob" DOUBLE PRECISION NOT NULL,
  "away_points" INTEGER NOT NULL,
  "away_team" TEXT NOT NULL,
  "home_win_prob" DOUBLE PRECISION NOT NULL,
  "home_points" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedBoxScore.players
CREATE TABLE "cfbd"."advanced_box_score_players" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedBoxScore.teams
CREATE TABLE "cfbd"."advanced_box_score_teams" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat
CREATE TABLE "cfbd"."advanced_game_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  CONSTRAINT "ck_advanced_game_stat_season_type_enum" CHECK ("season_type" IN ('allstar', 'postseason', 'preseason', 'regular', 'spring_postseason', 'spring_regular'))
);

-- Source: AdvancedGameStat.defense
CREATE TABLE "cfbd"."advanced_game_stat_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "open_field_yards_total" INTEGER,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.defense.passingDowns
CREATE TABLE "cfbd"."advanced_game_stat_defense_passing_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.defense.passingPlays
CREATE TABLE "cfbd"."advanced_game_stat_defense_passing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.defense.rushingPlays
CREATE TABLE "cfbd"."advanced_game_stat_defense_rushing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.defense.standardDowns
CREATE TABLE "cfbd"."advanced_game_stat_defense_standard_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.offense
CREATE TABLE "cfbd"."advanced_game_stat_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "open_field_yards_total" INTEGER NOT NULL,
  "open_field_yards" DOUBLE PRECISION,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.offense.passingDowns
CREATE TABLE "cfbd"."advanced_game_stat_offense_passing_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.offense.passingPlays
CREATE TABLE "cfbd"."advanced_game_stat_offense_passing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.offense.rushingPlays
CREATE TABLE "cfbd"."advanced_game_stat_offense_rushing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedGameStat.offense.standardDowns
CREATE TABLE "cfbd"."advanced_game_stat_offense_standard_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat
CREATE TABLE "cfbd"."advanced_season_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

-- Source: AdvancedSeasonStat.defense
CREATE TABLE "cfbd"."advanced_season_stat_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL,
  "total_opportunies" INTEGER NOT NULL,
  "open_field_yards_total" INTEGER NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.defense.fieldPosition
CREATE TABLE "cfbd"."advanced_season_stat_defense_field_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "average_predicted_points" DOUBLE PRECISION,
  "average_start" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.defense.havoc
CREATE TABLE "cfbd"."advanced_season_stat_defense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.defense.passingDowns
CREATE TABLE "cfbd"."advanced_season_stat_defense_passing_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.defense.passingPlays
CREATE TABLE "cfbd"."advanced_season_stat_defense_passing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.defense.rushingPlays
CREATE TABLE "cfbd"."advanced_season_stat_defense_rushing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.defense.standardDowns
CREATE TABLE "cfbd"."advanced_season_stat_defense_standard_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.offense
CREATE TABLE "cfbd"."advanced_season_stat_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL,
  "total_opportunies" INTEGER NOT NULL,
  "open_field_yards_total" INTEGER NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.offense.fieldPosition
CREATE TABLE "cfbd"."advanced_season_stat_offense_field_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "average_predicted_points" DOUBLE PRECISION,
  "average_start" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.offense.havoc
CREATE TABLE "cfbd"."advanced_season_stat_offense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.offense.passingDowns
CREATE TABLE "cfbd"."advanced_season_stat_offense_passing_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.offense.passingPlays
CREATE TABLE "cfbd"."advanced_season_stat_offense_passing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.offense.rushingPlays
CREATE TABLE "cfbd"."advanced_season_stat_offense_rushing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AdvancedSeasonStat.offense.standardDowns
CREATE TABLE "cfbd"."advanced_season_stat_offense_standard_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: AggregatedTeamRecruiting
CREATE TABLE "cfbd"."aggregated_team_recruiting" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "position_group" TEXT,
  "average_rating" DOUBLE PRECISION NOT NULL,
  "total_rating" DOUBLE PRECISION NOT NULL,
  "commits" INTEGER NOT NULL,
  "average_stars" DOUBLE PRECISION NOT NULL
);

-- Source: BettingGame
CREATE TABLE "cfbd"."betting_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "home_team_id" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "home_conference" TEXT,
  "home_classification" TEXT,
  "home_score" INTEGER,
  "away_team_id" INTEGER NOT NULL,
  "away_team" TEXT NOT NULL,
  "away_conference" TEXT,
  "away_classification" TEXT,
  "away_score" INTEGER,
  CONSTRAINT "ck_betting_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_betting_game_home_classification_enum" CHECK ("home_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii')),
  CONSTRAINT "ck_betting_game_away_classification_enum" CHECK ("away_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: CalendarWeek
CREATE TABLE "cfbd"."calendar_week" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "end_date" TIMESTAMPTZ NOT NULL,
  "first_game_start" TIMESTAMPTZ NOT NULL,
  "last_game_start" TIMESTAMPTZ NOT NULL,
  CONSTRAINT "ck_calendar_week_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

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

-- Source: CfpPlayoffNotFound
CREATE TABLE "cfbd"."cfp_playoff_not_found" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "message" TEXT NOT NULL,
  CONSTRAINT "ck_cfp_playoff_not_found_message_enum" CHECK ("message" IN ('CFP playoff not found'))
);

-- Source: Coach
CREATE TABLE "cfbd"."coach" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL,
  "hire_date" TIMESTAMPTZ
);

-- Source: CoachAlmaMater
CREATE TABLE "cfbd"."coach_alma_mater" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL
);

-- Source: CoachCareer
CREATE TABLE "cfbd"."coach_career" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "win_percentage" DOUBLE PRECISION,
  "seasons" INTEGER NOT NULL,
  "teams" INTEGER NOT NULL,
  "first_year" INTEGER NOT NULL,
  "last_year" INTEGER NOT NULL
);

-- Source: CoachCfpContext
CREATE TABLE "cfbd"."coach_cfp_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "appeared" BOOLEAN NOT NULL,
  "seed" INTEGER,
  "outcome" TEXT,
  CONSTRAINT "ck_coach_cfp_context_outcome_enum" CHECK ("outcome" IN ('active', 'eliminated', 'champion'))
);

-- Source: CoachDraftContext
CREATE TABLE "cfbd"."coach_draft_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "total_picks" INTEGER NOT NULL,
  "first_round_picks" INTEGER NOT NULL
);

-- Source: CoachNotFound
CREATE TABLE "cfbd"."coach_not_found" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "message" TEXT NOT NULL,
  CONSTRAINT "ck_coach_not_found_message_enum" CHECK ("message" IN ('Coach not found'))
);

-- Source: CoachPollResume
CREATE TABLE "cfbd"."coach_poll_resume" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "preseason_rank" INTEGER,
  "postseason_rank" INTEGER,
  "best_rank" INTEGER,
  "weeks_ranked" INTEGER NOT NULL,
  "weeks_top_ten" INTEGER NOT NULL
);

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

-- Source: CoachRatingContext
CREATE TABLE "cfbd"."coach_rating_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "sp_special_teams" DOUBLE PRECISION,
  "strength_of_schedule" DOUBLE PRECISION,
  "second_order_wins" DOUBLE PRECISION,
  "fpi" DOUBLE PRECISION
);

-- Source: CoachRatingContext.yearOverYear
CREATE TABLE "cfbd"."coach_rating_context_year_over_year" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "sp_overall" DOUBLE PRECISION,
  "srs" DOUBLE PRECISION,
  "wins" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: CoachRecord
CREATE TABLE "cfbd"."coach_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "win_percentage" DOUBLE PRECISION
);

-- Source: CoachRecordSplits
CREATE TABLE "cfbd"."coach_record_splits" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "conference_ref_id" BIGINT NOT NULL,
  "postseason_ref_id" BIGINT NOT NULL,
  "home_ref_id" BIGINT NOT NULL,
  "away_ref_id" BIGINT NOT NULL,
  "neutral_ref_id" BIGINT NOT NULL
);

-- Source: CoachRecruitingContext
CREATE TABLE "cfbd"."coach_recruiting_context" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rank" INTEGER,
  "points" DOUBLE PRECISION,
  "talent" DOUBLE PRECISION
);

-- Source: CoachReference
CREATE TABLE "cfbd"."coach_reference" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL
);

-- Source: CoachScoring
CREATE TABLE "cfbd"."coach_scoring" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "points_for" INTEGER NOT NULL,
  "points_against" INTEGER NOT NULL,
  "average_point_differential" DOUBLE PRECISION
);

-- Source: CoachSeason
CREATE TABLE "cfbd"."coach_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT,
  "year" INTEGER NOT NULL,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "win_percentage" DOUBLE PRECISION,
  "preseason_rank" INTEGER,
  "postseason_rank" INTEGER,
  "srs" DOUBLE PRECISION,
  "sp_overall" DOUBLE PRECISION,
  "sp_offense" DOUBLE PRECISION,
  "sp_defense" DOUBLE PRECISION
);

-- Source: CoachSeasonTeamReference
CREATE TABLE "cfbd"."coach_season_team_reference" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT
);

-- Source: CoachTeamReference
CREATE TABLE "cfbd"."coach_team_reference" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL
);

-- Source: CoachTenure
CREATE TABLE "cfbd"."coach_tenure" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "coach_ref_id" BIGINT NOT NULL,
  "team_ref_id" BIGINT NOT NULL,
  "hire_date" TEXT,
  "start_year" INTEGER NOT NULL,
  "end_year" INTEGER,
  "effective_start" TIMESTAMPTZ,
  "effective_end" TIMESTAMPTZ,
  "is_interim" BOOLEAN NOT NULL,
  "active" BOOLEAN NOT NULL,
  "seasons" INTEGER NOT NULL,
  "record_ref_id" BIGINT NOT NULL,
  "attribution_complete" BOOLEAN NOT NULL
);

-- Source: Conference
CREATE TABLE "cfbd"."conference" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "short_name" TEXT,
  "abbreviation" TEXT,
  "classification" TEXT,
  "member_count" INTEGER NOT NULL,
  CONSTRAINT "ck_conference_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: ConferenceSP
CREATE TABLE "cfbd"."conference_sp" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "conference" TEXT NOT NULL,
  "rating" DOUBLE PRECISION NOT NULL,
  "second_order_wins" DOUBLE PRECISION,
  "sos" DOUBLE PRECISION
);

-- Source: ConferenceSP.defense
CREATE TABLE "cfbd"."conference_sp_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success" DOUBLE PRECISION,
  "rating" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: ConferenceSP.defense.havoc
CREATE TABLE "cfbd"."conference_sp_defense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: ConferenceSP.offense
CREATE TABLE "cfbd"."conference_sp_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "pace" DOUBLE PRECISION,
  "run_rate" DOUBLE PRECISION,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success" DOUBLE PRECISION,
  "rating" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: ConferenceSP.specialTeams
CREATE TABLE "cfbd"."conference_sp_special_teams" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rating" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: DetailedCoachSeason
CREATE TABLE "cfbd"."detailed_coach_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "win_percentage" DOUBLE PRECISION,
  "coach_ref_id" BIGINT NOT NULL,
  "team_ref_id" BIGINT NOT NULL,
  "year" INTEGER NOT NULL,
  "preseason_rank" INTEGER,
  "postseason_rank" INTEGER,
  "srs" DOUBLE PRECISION,
  "sp_overall" DOUBLE PRECISION,
  "sp_offense" DOUBLE PRECISION,
  "sp_defense" DOUBLE PRECISION,
  "team_metrics_ref_id" BIGINT NOT NULL,
  "recruiting_ref_id" BIGINT NOT NULL,
  "poll_resume_ref_id" BIGINT,
  "attribution_complete" BOOLEAN NOT NULL,
  "record_splits_ref_id" BIGINT,
  "scoring_ref_id" BIGINT,
  "cfp_ref_id" BIGINT NOT NULL,
  "draft_following_season_ref_id" BIGINT
);

-- Source: DraftPick
CREATE TABLE "cfbd"."draft_pick" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "college_athlete_id" INTEGER,
  "nfl_athlete_id" INTEGER NOT NULL,
  "college_id" INTEGER NOT NULL,
  "college_team" TEXT NOT NULL,
  "college_conference" TEXT,
  "nfl_team_id" INTEGER NOT NULL,
  "nfl_team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "overall" INTEGER NOT NULL,
  "round" INTEGER NOT NULL,
  "pick" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "height" DOUBLE PRECISION,
  "weight" INTEGER,
  "pre_draft_ranking" INTEGER,
  "pre_draft_position_ranking" INTEGER,
  "pre_draft_grade" INTEGER
);

-- Source: DraftPick.hometownInfo
CREATE TABLE "cfbd"."draft_pick_hometown_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "county_fips" TEXT,
  "longitude" TEXT,
  "latitude" TEXT,
  "country" TEXT,
  "state" TEXT,
  "city" TEXT,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: DraftPosition
CREATE TABLE "cfbd"."draft_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL,
  "abbreviation" TEXT NOT NULL
);

-- Source: DraftTeam
CREATE TABLE "cfbd"."draft_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "location" TEXT NOT NULL,
  "nickname" TEXT,
  "display_name" TEXT,
  "logo" TEXT
);

-- Source: Drive
CREATE TABLE "cfbd"."drive" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "offense" TEXT NOT NULL,
  "offense_conference" TEXT,
  "defense" TEXT NOT NULL,
  "defense_conference" TEXT,
  "game_id" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "drive_number" INTEGER,
  "scoring" BOOLEAN NOT NULL,
  "start_period" INTEGER NOT NULL,
  "start_yardline" INTEGER NOT NULL,
  "start_yards_to_goal" INTEGER NOT NULL,
  "end_period" INTEGER NOT NULL,
  "end_yardline" INTEGER NOT NULL,
  "end_yards_to_goal" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "yards" INTEGER NOT NULL,
  "drive_result" TEXT NOT NULL,
  "is_home_offense" BOOLEAN NOT NULL,
  "start_offense_score" INTEGER NOT NULL,
  "start_defense_score" INTEGER NOT NULL,
  "end_offense_score" INTEGER NOT NULL,
  "end_defense_score" INTEGER NOT NULL
);

-- Source: Drive.elapsed
CREATE TABLE "cfbd"."drive_elapsed" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" INTEGER,
  "minutes" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: Drive.endTime
CREATE TABLE "cfbd"."drive_end_time" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" INTEGER,
  "minutes" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: Drive.startTime
CREATE TABLE "cfbd"."drive_start_time" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" INTEGER,
  "minutes" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: ExpandedTeamSRS
CREATE TABLE "cfbd"."expanded_team_srs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "division" TEXT,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER,
  "classification" TEXT NOT NULL,
  CONSTRAINT "ck_expanded_team_srs_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: FieldErrors
CREATE TABLE "cfbd"."field_errors" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY
);

-- Source: FieldGoalEP
CREATE TABLE "cfbd"."field_goal_ep" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "yards_to_goal" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "expected_points" DOUBLE PRECISION NOT NULL
);

-- Source: FreePreviewAnalysis
CREATE TABLE "cfbd"."free_preview_analysis" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "broadcasts_ref_id" BIGINT NOT NULL,
  "odds_ref_id" BIGINT NOT NULL,
  "home_ref_id" BIGINT NOT NULL,
  "away_ref_id" BIGINT NOT NULL,
  "series_ref_id" BIGINT NOT NULL
);

-- Source: FreePreviewTeam
CREATE TABLE "cfbd"."free_preview_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "record_ref_id" BIGINT NOT NULL,
  "ratings_ref_id" BIGINT NOT NULL,
  "statistics_ref_id" BIGINT NOT NULL,
  "key_players_ref_id" BIGINT NOT NULL,
  "recent_results_ref_id" BIGINT NOT NULL
);

-- Source: Game
CREATE TABLE "cfbd"."game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "start_time_tbd" BOOLEAN NOT NULL,
  "completed" BOOLEAN NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "conference_game" BOOLEAN NOT NULL,
  "attendance" INTEGER,
  "venue_id" INTEGER,
  "venue" TEXT,
  "home_id" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "home_conference" TEXT,
  "home_classification" TEXT,
  "home_points" INTEGER,
  "home_postgame_win_probability" DOUBLE PRECISION,
  "home_pregame_elo" INTEGER,
  "home_postgame_elo" INTEGER,
  "away_id" INTEGER NOT NULL,
  "away_team" TEXT NOT NULL,
  "away_conference" TEXT,
  "away_classification" TEXT,
  "away_points" INTEGER,
  "away_postgame_win_probability" DOUBLE PRECISION,
  "away_pregame_elo" INTEGER,
  "away_postgame_elo" INTEGER,
  "excitement_index" DOUBLE PRECISION,
  "highlights" TEXT,
  "notes" TEXT,
  "playoff_ref_id" BIGINT,
  CONSTRAINT "ck_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_game_home_classification_enum" CHECK ("home_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii')),
  CONSTRAINT "ck_game_away_classification_enum" CHECK ("away_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: Game.awayLineScores[]
CREATE TABLE "cfbd"."game_away_line_scores" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_game_away_line_scores_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: GameHavocStats
CREATE TABLE "cfbd"."game_havoc_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "opponent_conference" TEXT,
  CONSTRAINT "ck_game_havoc_stats_season_type_enum" CHECK ("season_type" IN ('allstar', 'postseason', 'preseason', 'regular', 'spring_postseason', 'spring_regular'))
);

-- Source: GameHavocStats.defense
CREATE TABLE "cfbd"."game_havoc_stats_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db_havoc_rate" DOUBLE PRECISION NOT NULL,
  "front_seven_havoc_rate" DOUBLE PRECISION NOT NULL,
  "havoc_rate" DOUBLE PRECISION NOT NULL,
  "db_havoc_events" DOUBLE PRECISION NOT NULL,
  "front_seven_havoc_events" DOUBLE PRECISION NOT NULL,
  "total_havoc_events" DOUBLE PRECISION NOT NULL,
  "total_plays" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: GameHavocStats.offense
CREATE TABLE "cfbd"."game_havoc_stats_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db_havoc_rate" DOUBLE PRECISION NOT NULL,
  "front_seven_havoc_rate" DOUBLE PRECISION NOT NULL,
  "havoc_rate" DOUBLE PRECISION NOT NULL,
  "db_havoc_events" DOUBLE PRECISION NOT NULL,
  "front_seven_havoc_events" DOUBLE PRECISION NOT NULL,
  "total_havoc_events" DOUBLE PRECISION NOT NULL,
  "total_plays" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: Game.homeLineScores[]
CREATE TABLE "cfbd"."game_home_line_scores" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_game_home_line_scores_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: GameLine
CREATE TABLE "cfbd"."game_line" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "provider" TEXT NOT NULL,
  "spread" DOUBLE PRECISION,
  "formatted_spread" TEXT NOT NULL,
  "spread_open" DOUBLE PRECISION,
  "over_under" DOUBLE PRECISION,
  "over_under_open" DOUBLE PRECISION,
  "home_moneyline" DOUBLE PRECISION,
  "away_moneyline" DOUBLE PRECISION
);

-- Source: GameMedia
CREATE TABLE "cfbd"."game_media" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_time" TIMESTAMPTZ NOT NULL,
  "is_start_time_tbd" BOOLEAN NOT NULL,
  "home_team" TEXT NOT NULL,
  "home_conference" TEXT,
  "away_team" TEXT NOT NULL,
  "away_conference" TEXT,
  "media_type" TEXT NOT NULL,
  "outlet" TEXT NOT NULL,
  CONSTRAINT "ck_game_media_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_game_media_media_type_enum" CHECK ("media_type" IN ('tv', 'radio', 'web', 'ppv', 'mobile'))
);

-- Source: GamePlayerStatCategories
CREATE TABLE "cfbd"."game_player_stat_categories" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL
);

-- Source: GamePlayerStatPlayer
CREATE TABLE "cfbd"."game_player_stat_player" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "stat" TEXT NOT NULL
);

-- Source: GamePlayerStatTypes
CREATE TABLE "cfbd"."game_player_stat_types" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL
);

-- Source: GamePlayerStats
CREATE TABLE "cfbd"."game_player_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL
);

-- Source: GamePlayerStatsTeam
CREATE TABLE "cfbd"."game_player_stats_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "home_away" TEXT NOT NULL,
  "points" INTEGER,
  CONSTRAINT "ck_game_player_stats_team_home_away_enum" CHECK ("home_away" IN ('home', 'away'))
);

-- Source: GamePlayoff
CREATE TABLE "cfbd"."game_playoff" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "competition" TEXT NOT NULL,
  "format" TEXT NOT NULL,
  "round" TEXT NOT NULL,
  "round_name" TEXT NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "home_seed" INTEGER,
  "away_seed" INTEGER,
  "bowl_name" TEXT,
  CONSTRAINT "ck_game_playoff_competition_enum" CHECK ("competition" IN ('cfp')),
  CONSTRAINT "ck_game_playoff_round_enum" CHECK ("round" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

-- Source: GamePreview
CREATE TABLE "cfbd"."game_preview" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "game_ref_id" BIGINT NOT NULL,
  "availability" TEXT NOT NULL,
  "reason" TEXT,
  "analysis_ref_id" BIGINT,
  CONSTRAINT "ck_game_preview_availability_enum" CHECK ("availability" IN ('pregame', 'metadata_only')),
  CONSTRAINT "ck_game_preview_reason_enum" CHECK ("reason" IN ('game_started', 'game_completed', 'kickoff_reached', 'kickoff_unknown', NULL))
);

-- Source: GamePreviewError
CREATE TABLE "cfbd"."game_preview_error" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "message" TEXT NOT NULL
);

-- Source: GamePreviewMetadata
CREATE TABLE "cfbd"."game_preview_metadata" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_date" TIMESTAMPTZ,
  "start_time_tbd" BOOLEAN,
  "status" TEXT NOT NULL,
  "status_checked_at" TIMESTAMPTZ NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "conference_game" BOOLEAN,
  "venue_ref_id" BIGINT,
  "home_team_ref_id" BIGINT NOT NULL,
  "away_team_ref_id" BIGINT NOT NULL,
  "playoff_ref_id" BIGINT,
  CONSTRAINT "ck_game_preview_metadata_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason', 'preseason')),
  CONSTRAINT "ck_game_preview_metadata_status_enum" CHECK ("status" IN ('scheduled', 'in_progress', 'completed'))
);

-- Source: GameSchedule
CREATE TABLE "cfbd"."game_schedule" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "selection" TEXT NOT NULL,
  "window_ref_id" BIGINT,
  "following_window_ref_id" BIGINT,
  CONSTRAINT "ck_game_schedule_selection_enum" CHECK ("selection" IN ('active', 'next', 'explicit', 'none'))
);

-- Source: GameSchedule.filters
CREATE TABLE "cfbd"."game_schedule_filters" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "conference" TEXT,
  "classification" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  CONSTRAINT "ck_game_schedule_filters_classification_enum" CHECK ("classification" IN ('fbs', 'fcs'))
);

-- Source: GameTeamStats
CREATE TABLE "cfbd"."game_team_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL
);

-- Source: GameTeamStatsTeam
CREATE TABLE "cfbd"."game_team_stats_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "home_away" TEXT NOT NULL,
  "points" INTEGER,
  CONSTRAINT "ck_game_team_stats_team_home_away_enum" CHECK ("home_away" IN ('home', 'away'))
);

-- Source: GameTeamStatsTeamStat
CREATE TABLE "cfbd"."game_team_stats_team_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "category" TEXT NOT NULL,
  "stat" TEXT NOT NULL
);

-- Source: GameWeather
CREATE TABLE "cfbd"."game_weather" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_time" TIMESTAMPTZ NOT NULL,
  "game_indoors" BOOLEAN NOT NULL,
  "home_team" TEXT NOT NULL,
  "home_conference" TEXT,
  "away_team" TEXT NOT NULL,
  "away_conference" TEXT,
  "venue_id" INTEGER NOT NULL,
  "venue" TEXT NOT NULL,
  "temperature" DOUBLE PRECISION,
  "dew_point" DOUBLE PRECISION,
  "humidity" DOUBLE PRECISION,
  "precipitation" DOUBLE PRECISION,
  "snowfall" DOUBLE PRECISION,
  "wind_direction" DOUBLE PRECISION,
  "wind_speed" DOUBLE PRECISION,
  "pressure" DOUBLE PRECISION,
  "weather_condition_code" DOUBLE PRECISION,
  "weather_condition" TEXT,
  CONSTRAINT "ck_game_weather_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: KickerPAAR
CREATE TABLE "cfbd"."kicker_paar" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "paar" DOUBLE PRECISION NOT NULL,
  "attempts" INTEGER NOT NULL
);

-- Source: LiveGame
CREATE TABLE "cfbd"."live_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "status" TEXT NOT NULL,
  "period" INTEGER,
  "clock" TEXT NOT NULL,
  "possession" TEXT NOT NULL,
  "down" INTEGER,
  "distance" INTEGER,
  "yards_to_goal" INTEGER
);

-- Source: LiveGameDrive
CREATE TABLE "cfbd"."live_game_drive" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "offense_id" INTEGER NOT NULL,
  "offense" TEXT NOT NULL,
  "defense_id" INTEGER NOT NULL,
  "defense" TEXT NOT NULL,
  "play_count" INTEGER NOT NULL,
  "yards" INTEGER NOT NULL,
  "start_period" INTEGER NOT NULL,
  "start_clock" TEXT,
  "start_yards_to_goal" INTEGER NOT NULL,
  "end_period" INTEGER,
  "end_clock" TEXT,
  "end_yards_to_goal" INTEGER,
  "duration" TEXT,
  "scoring_opportunity" BOOLEAN NOT NULL,
  "result" TEXT NOT NULL,
  "points_gained" INTEGER NOT NULL
);

-- Source: LiveGamePlay
CREATE TABLE "cfbd"."live_game_play" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "home_score" INTEGER NOT NULL,
  "away_score" INTEGER NOT NULL,
  "period" INTEGER NOT NULL,
  "clock" TEXT NOT NULL,
  "wall_clock" TIMESTAMPTZ NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "down" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "yards_to_goal" INTEGER NOT NULL,
  "yards_gained" INTEGER NOT NULL,
  "play_type_id" INTEGER NOT NULL,
  "play_type" TEXT NOT NULL,
  "epa" DOUBLE PRECISION,
  "garbage_time" BOOLEAN NOT NULL,
  "success" BOOLEAN NOT NULL,
  "rush_pass" TEXT NOT NULL,
  "down_type" TEXT NOT NULL,
  "play_text" TEXT NOT NULL,
  CONSTRAINT "ck_live_game_play_rush_pass_enum" CHECK ("rush_pass" IN ('rush', 'pass', 'other')),
  CONSTRAINT "ck_live_game_play_down_type_enum" CHECK ("down_type" IN ('passing', 'standard'))
);

-- Source: LiveGameTeam
CREATE TABLE "cfbd"."live_game_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "home_away" TEXT NOT NULL,
  "points" INTEGER NOT NULL,
  "drives" INTEGER NOT NULL,
  "scoring_opportunities" INTEGER NOT NULL,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL,
  "average_start_yard_line" DOUBLE PRECISION,
  "plays" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_per_rush" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_per_rush" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_per_rush" DOUBLE PRECISION NOT NULL,
  "epa_per_play" DOUBLE PRECISION NOT NULL,
  "total_epa" DOUBLE PRECISION NOT NULL,
  "passing_epa" DOUBLE PRECISION NOT NULL,
  "epa_per_pass" DOUBLE PRECISION NOT NULL,
  "rushing_epa" DOUBLE PRECISION NOT NULL,
  "epa_per_rush" DOUBLE PRECISION NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "standard_down_success_rate" DOUBLE PRECISION NOT NULL,
  "passing_down_success_rate" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "deserve_to_win" DOUBLE PRECISION,
  CONSTRAINT "ck_live_game_team_home_away_enum" CHECK ("home_away" IN ('home', 'away'))
);

-- Source: LiveGameTeam.lineScores[]
CREATE TABLE "cfbd"."live_game_team_line_scores" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_live_game_team_line_scores_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: Matchup
CREATE TABLE "cfbd"."matchup" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team1" TEXT NOT NULL,
  "team2" TEXT NOT NULL,
  "start_year" INTEGER,
  "end_year" INTEGER,
  "team1_wins" INTEGER NOT NULL,
  "team2_wins" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL
);

-- Source: MatchupGame
CREATE TABLE "cfbd"."matchup_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "date" TEXT NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "venue" TEXT,
  "home_team" TEXT NOT NULL,
  "home_score" INTEGER,
  "away_team" TEXT NOT NULL,
  "away_score" INTEGER,
  "winner" TEXT
);

-- Source: derived:DraftPick+DraftTeam
CREATE TABLE "cfbd"."nfl_team" (
  "nfl_team_id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "location" TEXT NOT NULL,
  "nickname" TEXT,
  "display_name" TEXT,
  "logo" TEXT,
  CONSTRAINT "pk_nfl_team_nfl_team_id" PRIMARY KEY ("nfl_team_id")
);

-- Source: PassingLocationProduction
CREATE TABLE "cfbd"."passing_location_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "attempts" INTEGER NOT NULL,
  "completions" INTEGER NOT NULL,
  "incompletions" INTEGER NOT NULL,
  "interceptions" INTEGER NOT NULL,
  "completion_rate" DOUBLE PRECISION,
  "air_yards_attempts_available" INTEGER NOT NULL,
  "total_air_yards" INTEGER,
  "average_depth_of_target" DOUBLE PRECISION,
  "total_yards_attempts_available" INTEGER NOT NULL,
  "total_yards" INTEGER,
  "yards_after_catch_attempts_available" INTEGER NOT NULL,
  "total_yards_after_catch" INTEGER,
  "average_yards_after_catch" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "ppa_attempts_available" INTEGER NOT NULL,
  "success_attempts_available" INTEGER NOT NULL,
  "successful_attempts" INTEGER NOT NULL,
  "successful_ppa_attempts_available" INTEGER NOT NULL,
  "yards_per_attempt" DOUBLE PRECISION,
  "air_yards_per_attempt" DOUBLE PRECISION
);

-- Source: PassingLocations
CREATE TABLE "cfbd"."passing_locations" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "short_left_ref_id" BIGINT NOT NULL,
  "short_middle_ref_id" BIGINT NOT NULL,
  "short_right_ref_id" BIGINT NOT NULL,
  "deep_left_ref_id" BIGINT NOT NULL,
  "deep_middle_ref_id" BIGINT NOT NULL,
  "deep_right_ref_id" BIGINT NOT NULL,
  "unknown_ref_id" BIGINT NOT NULL
);

-- Source: PassingPlay
CREATE TABLE "cfbd"."passing_play" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "play_id" TEXT NOT NULL,
  "drive_id" TEXT NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "offense_id" INTEGER NOT NULL,
  "offense" TEXT NOT NULL,
  "offense_conference" TEXT,
  "defense_id" INTEGER NOT NULL,
  "defense" TEXT NOT NULL,
  "defense_conference" TEXT,
  "period" INTEGER NOT NULL,
  "clock_ref_id" BIGINT NOT NULL,
  "down" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "play_text" TEXT,
  "passer_id" TEXT,
  "passer" TEXT,
  "target_id" TEXT,
  "target" TEXT,
  "outcome" TEXT NOT NULL,
  "air_yards" INTEGER,
  "pass_depth" TEXT,
  "pass_direction" TEXT,
  "pass_location" TEXT,
  "total_yards" INTEGER,
  "yards_after_catch" INTEGER,
  "start_yardline" INTEGER NOT NULL,
  "start_yards_to_goal" INTEGER NOT NULL,
  "target_yards_to_goal" INTEGER,
  "is_spike" BOOLEAN NOT NULL,
  "is_throwaway" BOOLEAN NOT NULL,
  "is_intentional_grounding" BOOLEAN NOT NULL,
  "completion_probability" DOUBLE PRECISION,
  "cpoe" DOUBLE PRECISION,
  "parse_status" TEXT NOT NULL,
  "ppa" DOUBLE PRECISION,
  "success" BOOLEAN,
  "location_analysis_eligible" BOOLEAN NOT NULL,
  CONSTRAINT "ck_passing_play_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_passing_play_outcome_enum" CHECK ("outcome" IN ('completion', 'incompletion', 'interception')),
  CONSTRAINT "ck_passing_play_pass_depth_enum" CHECK ("pass_depth" IN ('short', 'deep')),
  CONSTRAINT "ck_passing_play_pass_direction_enum" CHECK ("pass_direction" IN ('left', 'middle', 'right')),
  CONSTRAINT "ck_passing_play_pass_location_enum" CHECK ("pass_location" IN ('short left', 'short middle', 'short right', 'deep left', 'deep middle', 'deep right')),
  CONSTRAINT "ck_passing_play_parse_status_enum" CHECK ("parse_status" IN ('complete', 'partial', 'invalid'))
);

-- Source: PassingPlayClock
CREATE TABLE "cfbd"."passing_play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "minutes" INTEGER NOT NULL,
  "seconds" INTEGER NOT NULL
);

-- Source: PassingProduction
CREATE TABLE "cfbd"."passing_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "attempts" INTEGER NOT NULL,
  "completions" INTEGER NOT NULL,
  "incompletions" INTEGER NOT NULL,
  "interceptions" INTEGER NOT NULL,
  "completion_rate" DOUBLE PRECISION,
  "air_yards_attempts_available" INTEGER NOT NULL,
  "total_air_yards" INTEGER,
  "average_depth_of_target" DOUBLE PRECISION,
  "total_yards_attempts_available" INTEGER NOT NULL,
  "total_yards" INTEGER,
  "yards_after_catch_attempts_available" INTEGER NOT NULL,
  "total_yards_after_catch" INTEGER,
  "average_yards_after_catch" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "ppa_attempts_available" INTEGER NOT NULL,
  "success_attempts_available" INTEGER NOT NULL,
  "successful_attempts" INTEGER NOT NULL,
  "successful_ppa_attempts_available" INTEGER NOT NULL,
  "cpoe_attempts_available" INTEGER NOT NULL,
  "cpoe_completions" INTEGER NOT NULL,
  "expected_completions" DOUBLE PRECISION,
  "expected_completion_rate" DOUBLE PRECISION,
  "cpoe" DOUBLE PRECISION,
  "location_eligible_attempts" INTEGER NOT NULL,
  "location_available_attempts" INTEGER NOT NULL,
  "locations_ref_id" BIGINT NOT NULL
);

-- Source: Pick_KickerPAAR.Exclude_keyofKickerPAAR.attempts__
CREATE TABLE "cfbd"."pick_kicker_paar_exclude_keyof_kicker_paar_attempts" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "paar" DOUBLE PRECISION NOT NULL
);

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

-- Source: Play
CREATE TABLE "cfbd"."play" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "drive_id" TEXT NOT NULL,
  "game_id" INTEGER NOT NULL,
  "drive_number" INTEGER,
  "play_number" INTEGER,
  "offense" TEXT NOT NULL,
  "offense_conference" TEXT,
  "offense_score" INTEGER NOT NULL,
  "defense" TEXT NOT NULL,
  "home" TEXT NOT NULL,
  "away" TEXT NOT NULL,
  "defense_conference" TEXT,
  "defense_score" INTEGER NOT NULL,
  "period" INTEGER NOT NULL,
  "offense_timeouts" INTEGER,
  "defense_timeouts" INTEGER,
  "yardline" INTEGER NOT NULL,
  "yards_to_goal" INTEGER NOT NULL,
  "down" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "yards_gained" INTEGER NOT NULL,
  "scoring" BOOLEAN NOT NULL,
  "play_type" TEXT NOT NULL,
  "play_text" TEXT,
  "ppa" DOUBLE PRECISION,
  "wallclock" TEXT
);

-- Source: Play.clock
CREATE TABLE "cfbd"."play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" INTEGER,
  "minutes" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayStat
CREATE TABLE "cfbd"."play_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" DOUBLE PRECISION NOT NULL,
  "season" DOUBLE PRECISION NOT NULL,
  "week" DOUBLE PRECISION NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  "team_score" DOUBLE PRECISION NOT NULL,
  "opponent_score" DOUBLE PRECISION NOT NULL,
  "drive_id" TEXT NOT NULL,
  "play_id" TEXT NOT NULL,
  "period" DOUBLE PRECISION NOT NULL,
  "yards_to_goal" DOUBLE PRECISION NOT NULL,
  "down" DOUBLE PRECISION NOT NULL,
  "distance" DOUBLE PRECISION NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "stat_type" TEXT NOT NULL,
  "stat" DOUBLE PRECISION NOT NULL
);

-- Source: PlayStat.clock
CREATE TABLE "cfbd"."play_stat_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "seconds" DOUBLE PRECISION,
  "minutes" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayStatType
CREATE TABLE "cfbd"."play_stat_type" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "name" TEXT NOT NULL
);

-- Source: PlayType
CREATE TABLE "cfbd"."play_type" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "text" TEXT NOT NULL,
  "abbreviation" TEXT
);

-- Source: PlayWinProbability
CREATE TABLE "cfbd"."play_win_probability" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "play_id" TEXT NOT NULL,
  "play_text" TEXT NOT NULL,
  "home_id" INTEGER NOT NULL,
  "home" TEXT NOT NULL,
  "away_id" INTEGER NOT NULL,
  "away" TEXT NOT NULL,
  "spread" DOUBLE PRECISION NOT NULL,
  "home_ball" BOOLEAN NOT NULL,
  "home_score" INTEGER NOT NULL,
  "away_score" INTEGER NOT NULL,
  "yard_line" INTEGER NOT NULL,
  "down" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "home_win_probability" DOUBLE PRECISION NOT NULL,
  "play_number" INTEGER NOT NULL
);

-- Source: derived:PlayerSearchResult+PlayerUsage+RosterPlayer
CREATE TABLE "cfbd"."player" (
  "id" TEXT NOT NULL,
  CONSTRAINT "pk_player_id" PRIMARY KEY ("id")
);

-- Source: PlayerGamePredictedPointsAdded
CREATE TABLE "cfbd"."player_game_predicted_points_added" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  CONSTRAINT "ck_player_game_predicted_points_added_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: PlayerGamePredictedPointsAdded.averagePPA
CREATE TABLE "cfbd"."player_game_predicted_points_added_average_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "all" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerGameSuccessRate
CREATE TABLE "cfbd"."player_game_success_rate" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "game_id" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_player_game_success_rate_season_type_enum" CHECK ("season_type" IN ('allstar', 'postseason', 'preseason', 'regular', 'spring_postseason', 'spring_regular'))
);

-- Source: PlayerGameUsage
CREATE TABLE "cfbd"."player_game_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "total" DOUBLE PRECISION NOT NULL,
  "quarter1" DOUBLE PRECISION,
  "quarter2" DOUBLE PRECISION,
  "quarter3" DOUBLE PRECISION,
  "quarter4" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "position" TEXT NOT NULL
);

-- Source: PlayerPassingGame
CREATE TABLE "cfbd"."player_passing_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "attempts" INTEGER NOT NULL,
  "completions" INTEGER NOT NULL,
  "incompletions" INTEGER NOT NULL,
  "interceptions" INTEGER NOT NULL,
  "completion_rate" DOUBLE PRECISION,
  "air_yards_attempts_available" INTEGER NOT NULL,
  "total_air_yards" INTEGER,
  "average_depth_of_target" DOUBLE PRECISION,
  "total_yards_attempts_available" INTEGER NOT NULL,
  "total_yards" INTEGER,
  "yards_after_catch_attempts_available" INTEGER NOT NULL,
  "total_yards_after_catch" INTEGER,
  "average_yards_after_catch" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "ppa_attempts_available" INTEGER NOT NULL,
  "success_attempts_available" INTEGER NOT NULL,
  "successful_attempts" INTEGER NOT NULL,
  "successful_ppa_attempts_available" INTEGER NOT NULL,
  "cpoe_attempts_available" INTEGER NOT NULL,
  "cpoe_completions" INTEGER NOT NULL,
  "expected_completions" DOUBLE PRECISION,
  "expected_completion_rate" DOUBLE PRECISION,
  "cpoe" DOUBLE PRECISION,
  "location_eligible_attempts" INTEGER NOT NULL,
  "location_available_attempts" INTEGER NOT NULL,
  "locations_ref_id" BIGINT NOT NULL,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  CONSTRAINT "ck_player_passing_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: PlayerPassingSeason
CREATE TABLE "cfbd"."player_passing_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "attempts" INTEGER NOT NULL,
  "completions" INTEGER NOT NULL,
  "incompletions" INTEGER NOT NULL,
  "interceptions" INTEGER NOT NULL,
  "completion_rate" DOUBLE PRECISION,
  "air_yards_attempts_available" INTEGER NOT NULL,
  "total_air_yards" INTEGER,
  "average_depth_of_target" DOUBLE PRECISION,
  "total_yards_attempts_available" INTEGER NOT NULL,
  "total_yards" INTEGER,
  "yards_after_catch_attempts_available" INTEGER NOT NULL,
  "total_yards_after_catch" INTEGER,
  "average_yards_after_catch" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "ppa_attempts_available" INTEGER NOT NULL,
  "success_attempts_available" INTEGER NOT NULL,
  "successful_attempts" INTEGER NOT NULL,
  "successful_ppa_attempts_available" INTEGER NOT NULL,
  "cpoe_attempts_available" INTEGER NOT NULL,
  "cpoe_completions" INTEGER NOT NULL,
  "expected_completions" DOUBLE PRECISION,
  "expected_completion_rate" DOUBLE PRECISION,
  "cpoe" DOUBLE PRECISION,
  "location_eligible_attempts" INTEGER NOT NULL,
  "location_available_attempts" INTEGER NOT NULL,
  "locations_ref_id" BIGINT NOT NULL,
  "season" INTEGER NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT
);

-- Source: PlayerPPA
CREATE TABLE "cfbd"."player_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "average_ref_id" BIGINT NOT NULL,
  "cumulative_ref_id" BIGINT NOT NULL
);

-- Source: PlayerPPAChartItem
CREATE TABLE "cfbd"."player_ppachart_item" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "play_number" INTEGER NOT NULL,
  "avg_ppa" DOUBLE PRECISION NOT NULL
);

-- Source: PlayerPuntReturnProduction
CREATE TABLE "cfbd"."player_punt_return_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "returns" INTEGER NOT NULL,
  "return_yards_available" INTEGER NOT NULL,
  "return_yards" INTEGER,
  "yards_per_return" DOUBLE PRECISION,
  "longest_return" INTEGER,
  "returns20_plus" INTEGER NOT NULL,
  "return_touchdowns" INTEGER NOT NULL,
  "fair_catches" INTEGER NOT NULL,
  "muffs" INTEGER NOT NULL,
  "blocks" INTEGER NOT NULL
);

-- Source: PlayerPuntingGame
CREATE TABLE "cfbd"."player_punting_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "punting_ref_id" BIGINT,
  "returning_ref_id" BIGINT,
  CONSTRAINT "ck_player_punting_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: PlayerPuntingProduction
CREATE TABLE "cfbd"."player_punting_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "punts" INTEGER NOT NULL,
  "punt_yards_available" INTEGER NOT NULL,
  "punt_yards" INTEGER,
  "yards_per_punt" DOUBLE PRECISION,
  "longest_punt" INTEGER,
  "punts50_plus" INTEGER NOT NULL,
  "net_punt_yards_available" INTEGER NOT NULL,
  "net_punt_yards" INTEGER,
  "net_yards_per_punt" DOUBLE PRECISION,
  "touchbacks" INTEGER NOT NULL,
  "fair_catches" INTEGER NOT NULL,
  "out_of_bounds" INTEGER NOT NULL,
  "downed" INTEGER NOT NULL,
  "inside20" INTEGER NOT NULL,
  "blocked" INTEGER NOT NULL
);

-- Source: PlayerPuntingSeason
CREATE TABLE "cfbd"."player_punting_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "punting_ref_id" BIGINT,
  "returning_ref_id" BIGINT
);

-- Source: PlayerRushingGame
CREATE TABLE "cfbd"."player_rushing_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "attempts" INTEGER NOT NULL,
  "rushing_yards_available" INTEGER NOT NULL,
  "total_rushing_yards" INTEGER,
  "yards_per_carry" DOUBLE PRECISION,
  "individual_attempts" INTEGER NOT NULL,
  "unattributed_attempts" INTEGER NOT NULL,
  "sacks" INTEGER NOT NULL,
  "kneels" INTEGER NOT NULL,
  "team_rushes" INTEGER NOT NULL,
  "multi_carrier_attempts" INTEGER NOT NULL,
  "direction_eligible_attempts" INTEGER NOT NULL,
  "direction_available_attempts" INTEGER NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_total" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  CONSTRAINT "ck_player_rushing_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: PlayerRushingGame.directions
CREATE TABLE "cfbd"."player_rushing_game_directions" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "unknown_ref_id" BIGINT NOT NULL,
  "right_ref_id" BIGINT NOT NULL,
  "middle_ref_id" BIGINT NOT NULL,
  "left_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerRushingSeason
CREATE TABLE "cfbd"."player_rushing_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "attempts" INTEGER NOT NULL,
  "rushing_yards_available" INTEGER NOT NULL,
  "total_rushing_yards" INTEGER,
  "yards_per_carry" DOUBLE PRECISION,
  "individual_attempts" INTEGER NOT NULL,
  "unattributed_attempts" INTEGER NOT NULL,
  "sacks" INTEGER NOT NULL,
  "kneels" INTEGER NOT NULL,
  "team_rushes" INTEGER NOT NULL,
  "multi_carrier_attempts" INTEGER NOT NULL,
  "direction_eligible_attempts" INTEGER NOT NULL,
  "direction_available_attempts" INTEGER NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_total" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "season" INTEGER NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT
);

-- Source: PlayerRushingSeason.directions
CREATE TABLE "cfbd"."player_rushing_season_directions" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "unknown_ref_id" BIGINT NOT NULL,
  "right_ref_id" BIGINT NOT NULL,
  "middle_ref_id" BIGINT NOT NULL,
  "left_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSearchResult
CREATE TABLE "cfbd"."player_search_result" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "first_name" TEXT,
  "last_name" TEXT,
  "weight" INTEGER,
  "height" DOUBLE PRECISION,
  "jersey" INTEGER,
  "position" TEXT NOT NULL,
  "hometown" TEXT NOT NULL,
  "team_color" TEXT NOT NULL,
  "team_color_secondary" TEXT NOT NULL,
  "active_start_year" INTEGER,
  "active_end_year" INTEGER
);

-- Source: PlayerSearchTeamStint
CREATE TABLE "cfbd"."player_search_team_stint" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "start_year" INTEGER,
  "end_year" INTEGER
);

-- Source: PlayerSeasonOverview
CREATE TABLE "cfbd"."player_season_overview" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "games" INTEGER NOT NULL,
  "ppa_ref_id" BIGINT
);

-- Source: PlayerSeasonOverview.boxScoreStats
CREATE TABLE "cfbd"."player_season_overview_box_score_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSeasonOverviewCategory
CREATE TABLE "cfbd"."player_season_overview_category" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL
);

-- Source: PlayerSeasonOverviewPPA
CREATE TABLE "cfbd"."player_season_overview_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY
);

-- Source: PlayerSeasonOverviewPPA.average
CREATE TABLE "cfbd"."player_season_overview_ppa_average" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "all" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSeasonOverviewPPA.total
CREATE TABLE "cfbd"."player_season_overview_ppa_total" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "all" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSeasonOverviewStat
CREATE TABLE "cfbd"."player_season_overview_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL,
  "value" TEXT NOT NULL
);

-- Source: PlayerSeasonOverview.usage
CREATE TABLE "cfbd"."player_season_overview_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "overall" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSeasonPredictedPointsAdded
CREATE TABLE "cfbd"."player_season_predicted_points_added" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

-- Source: PlayerSeasonPredictedPointsAdded.averagePPA
CREATE TABLE "cfbd"."player_season_predicted_points_added_average_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "all" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSeasonPredictedPointsAdded.totalPPA
CREATE TABLE "cfbd"."player_season_predicted_points_added_total_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "all" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerSeasonSuccessRate
CREATE TABLE "cfbd"."player_season_success_rate" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL
);

-- Source: PlayerSourceAvailability
CREATE TABLE "cfbd"."player_source_availability" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_player_source_availability_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_player_source_availability_reason_enum" CHECK ("reason" IN ('no_data', 'source_error', 'invalid_data', NULL))
);

-- Source: PlayerStat
CREATE TABLE "cfbd"."player_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "player_id" TEXT NOT NULL,
  "player" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "category" TEXT NOT NULL,
  "stat_type" TEXT NOT NULL,
  "stat" TEXT NOT NULL
);

-- Source: PlayerStatsByQuarter
CREATE TABLE "cfbd"."player_stats_by_quarter" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "total" DOUBLE PRECISION NOT NULL,
  "quarter1" DOUBLE PRECISION,
  "quarter2" DOUBLE PRECISION,
  "quarter3" DOUBLE PRECISION,
  "quarter4" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL
);

-- Source: PlayerSuccessRateSplit
CREATE TABLE "cfbd"."player_success_rate_split" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "plays" INTEGER NOT NULL,
  "successes" INTEGER NOT NULL,
  "success_rate" DOUBLE PRECISION
);

-- Source: PlayerTransfer
CREATE TABLE "cfbd"."player_transfer" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "origin" TEXT NOT NULL,
  "destination" TEXT,
  "transfer_date" TIMESTAMPTZ,
  "rating" DOUBLE PRECISION,
  "stars" INTEGER,
  "eligibility" TEXT,
  CONSTRAINT "ck_player_transfer_eligibility_enum" CHECK ("eligibility" IN ('Withdrawn', 'TBD', 'PendingAppeal', 'SittingOne', 'Immediate'))
);

-- Source: PlayerUsage
CREATE TABLE "cfbd"."player_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

-- Source: PlayerUsage.usage
CREATE TABLE "cfbd"."player_usage_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "overall" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PlayerWeightedEPA
CREATE TABLE "cfbd"."player_weighted_epa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "wepa" DOUBLE PRECISION NOT NULL,
  "plays" INTEGER NOT NULL
);

-- Source: PlayoffAdvancement
CREATE TABLE "cfbd"."playoff_advancement" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "matchup_id" INTEGER NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "position" INTEGER NOT NULL
);

-- Source: PlayoffLinkedGame
CREATE TABLE "cfbd"."playoff_linked_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "completed" BOOLEAN NOT NULL,
  "home_team_ref_id" BIGINT NOT NULL,
  "home_points" INTEGER,
  "away_team_ref_id" BIGINT NOT NULL,
  "away_points" INTEGER,
  "venue_id" INTEGER,
  "venue" TEXT
);

-- Source: PlayoffMatchup
CREATE TABLE "cfbd"."playoff_matchup" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "round" TEXT NOT NULL,
  "round_name" TEXT NOT NULL,
  "round_order" INTEGER NOT NULL,
  "matchup_order" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ,
  "bowl_name" TEXT,
  "game_ref_id" BIGINT,
  "advances_to_ref_id" BIGINT,
  CONSTRAINT "ck_playoff_matchup_round_enum" CHECK ("round" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

-- Source: PlayoffMatchupSlot
CREATE TABLE "cfbd"."playoff_matchup_slot" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "seed" INTEGER,
  "participant_ref_id" BIGINT,
  "source_ref_id" BIGINT
);

-- Source: PlayoffMatchupSlotSource
CREATE TABLE "cfbd"."playoff_matchup_slot_source" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "matchup_id" INTEGER NOT NULL,
  "bracket_slot" TEXT NOT NULL,
  "outcome" TEXT NOT NULL,
  CONSTRAINT "ck_playoff_matchup_slot_source_outcome_enum" CHECK ("outcome" IN ('winner'))
);

-- Source: PlayoffParticipant
CREATE TABLE "cfbd"."playoff_participant" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_ref_id" BIGINT NOT NULL,
  "committee_rank" INTEGER,
  "seed" INTEGER NOT NULL,
  "bid_type" TEXT NOT NULL,
  "qualification_reason" TEXT,
  "conference_champion" BOOLEAN NOT NULL,
  "qualifying_conference" TEXT,
  "first_round_bye" BOOLEAN NOT NULL,
  "outcome" TEXT NOT NULL,
  "eliminated_round" TEXT,
  CONSTRAINT "ck_playoff_participant_bid_type_enum" CHECK ("bid_type" IN ('automatic', 'at_large')),
  CONSTRAINT "ck_playoff_participant_outcome_enum" CHECK ("outcome" IN ('active', 'eliminated', 'champion')),
  CONSTRAINT "ck_playoff_participant_eliminated_round_enum" CHECK ("eliminated_round" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

-- Source: PlayoffRoundRecord
CREATE TABLE "cfbd"."playoff_round_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "code" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "order" INTEGER NOT NULL,
  CONSTRAINT "ck_playoff_round_record_code_enum" CHECK ("code" IN ('first_round', 'quarterfinal', 'semifinal', 'championship'))
);

-- Source: PlayoffTeam
CREATE TABLE "cfbd"."playoff_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT
);

-- Source: Poll
CREATE TABLE "cfbd"."poll" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "poll" TEXT NOT NULL,
  "is_final" BOOLEAN
);

-- Source: PollRank
CREATE TABLE "cfbd"."poll_rank" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rank" INTEGER,
  "team_id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "conference" TEXT,
  "first_place_votes" INTEGER,
  "points" INTEGER
);

-- Source: PollWeek
CREATE TABLE "cfbd"."poll_week" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  CONSTRAINT "ck_poll_week_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: PredictedPointsValue
CREATE TABLE "cfbd"."predicted_points_value" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "yard_line" INTEGER NOT NULL,
  "predicted_points" DOUBLE PRECISION NOT NULL
);

-- Source: PregameWinProbability
CREATE TABLE "cfbd"."pregame_win_probability" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "game_id" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "away_team" TEXT NOT NULL,
  "spread" DOUBLE PRECISION NOT NULL,
  "home_win_probability" DOUBLE PRECISION NOT NULL,
  CONSTRAINT "ck_pregame_win_probability_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: PreviewAdjustedTeamMetrics
CREATE TABLE "cfbd"."preview_adjusted_team_metrics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "is_previous_season" BOOLEAN NOT NULL,
  "metrics_ref_id" BIGINT NOT NULL
);

-- Source: PreviewBroadcast
CREATE TABLE "cfbd"."preview_broadcast" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "media_type" TEXT NOT NULL,
  "outlet" TEXT NOT NULL,
  CONSTRAINT "ck_preview_broadcast_media_type_enum" CHECK ("media_type" IN ('tv', 'radio', 'web', 'ppv', 'mobile'))
);

-- Source: PreviewKeyPlayer
CREATE TABLE "cfbd"."preview_key_player" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "athlete_id" TEXT NOT NULL,
  "name" TEXT,
  "position" TEXT,
  "usage" DOUBLE PRECISION,
  "average_ppa" DOUBLE PRECISION,
  "total_ppa" DOUBLE PRECISION
);

-- Source: PreviewKeyPlayers
CREATE TABLE "cfbd"."preview_key_players" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "ppa_ref_id" BIGINT NOT NULL,
  "usage_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL,
  "receiving_ref_id" BIGINT NOT NULL
);

-- Source: PreviewKickerPaar
CREATE TABLE "cfbd"."preview_kicker_paar" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "paar" DOUBLE PRECISION NOT NULL,
  "attempts" INTEGER
);

-- Source: PreviewPlayerWepa
CREATE TABLE "cfbd"."preview_player_wepa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "year" INTEGER NOT NULL,
  "athlete_id" TEXT NOT NULL,
  "athlete_name" TEXT NOT NULL,
  "position" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "wepa" DOUBLE PRECISION NOT NULL,
  "plays" INTEGER
);

-- Source: PreviewSection_PreviewAdjustedTeamMetrics_
CREATE TABLE "cfbd"."preview_section_preview_adjusted_team_metrics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  "data_ref_id" BIGINT,
  CONSTRAINT "ck_preview_section_preview_adjusted_team_metrics_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_adjusted_team_metrics_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_PreviewBroadcast-Array_
CREATE TABLE "cfbd"."preview_section_preview_broadcast_array" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_preview_broadcast_array_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_broadcast_array_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_PreviewKeyPlayer-Array_
CREATE TABLE "cfbd"."preview_section_preview_key_player_array" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_preview_key_player_array_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_key_player_array_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_PreviewKickerPaar-Array_
CREATE TABLE "cfbd"."preview_section_preview_kicker_paar_array" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_preview_kicker_paar_array_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_kicker_paar_array_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_PreviewPlayerWepa-Array_
CREATE TABLE "cfbd"."preview_section_preview_player_wepa_array" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_preview_player_wepa_array_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_player_wepa_array_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_PreviewTeamStatistics_
CREATE TABLE "cfbd"."preview_section_preview_team_statistics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  "data_ref_id" BIGINT,
  CONSTRAINT "ck_preview_section_preview_team_statistics_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_preview_team_statistics_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_RecentResult-Array_
CREATE TABLE "cfbd"."preview_section_recent_result_array" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_recent_result_array_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_recent_result_array_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_SelectedOdds_
CREATE TABLE "cfbd"."preview_section_selected_odds" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  "data_ref_id" BIGINT,
  CONSTRAINT "ck_preview_section_selected_odds_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_selected_odds_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_SeriesHistory_
CREATE TABLE "cfbd"."preview_section_series_history" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  "data_ref_id" BIGINT,
  CONSTRAINT "ck_preview_section_series_history_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_series_history_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_TeamSeasonOverview-at-ratings_
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_ratings" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_team_season_overview_at_ratings_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_team_season_overview_at_ratings_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_TeamSeasonOverview-at-ratings_.data
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "srs_ref_id" BIGINT,
  "elo" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PreviewSection_TeamSeasonOverview-at-ratings_.data.core
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_core" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PreviewSection_TeamSeasonOverview-at-ratings_.data.fpi
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PreviewSection_TeamSeasonOverview-at-ratings_.data.sp
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_ratings_data_sp" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PreviewSection_TeamSeasonOverview-at-record_
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "status" TEXT NOT NULL,
  "reason" TEXT,
  "assembled_at" TIMESTAMPTZ NOT NULL,
  "source_updated_at" TIMESTAMPTZ,
  CONSTRAINT "ck_preview_section_team_season_overview_at_record_status_enum" CHECK ("status" IN ('available', 'no_data', 'unavailable')),
  CONSTRAINT "ck_preview_section_team_season_overview_at_record_reason_enum" CHECK ("reason" IN ('no_data', 'no_results_yet', 'source_error', 'invalid_data', NULL))
);

-- Source: PreviewSection_TeamSeasonOverview-at-record_.data
CREATE TABLE "cfbd"."preview_section_team_season_overview_at_record_data" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "ties" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "games" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: PreviewTeamIdentity
CREATE TABLE "cfbd"."preview_team_identity" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  "conference" TEXT,
  "conference_abbreviation" TEXT,
  "classification" TEXT,
  "points" INTEGER,
  CONSTRAINT "ck_preview_team_identity_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: PreviewTeamStatistics
CREATE TABLE "cfbd"."preview_team_statistics" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "stat_rankings_ref_id" BIGINT,
  "season" INTEGER NOT NULL,
  "is_previous_season" BOOLEAN NOT NULL,
  "advanced_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT,
  "rushing_ref_id" BIGINT
);

-- Source: PreviewVenue
CREATE TABLE "cfbd"."preview_venue" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "name" TEXT,
  "city" TEXT,
  "state" TEXT
);

-- Source: derived:SelectedOdds.providerId+provider
CREATE TABLE "cfbd"."provider" (
  "provider_id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  CONSTRAINT "ck_provider_name_enum" CHECK ("name" IN ('DraftKings', 'Bovada')),
  CONSTRAINT "pk_provider_provider_id" PRIMARY KEY ("provider_id")
);

-- Source: PuntingPlay
CREATE TABLE "cfbd"."punting_play" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "play_id" TEXT NOT NULL,
  "drive_id" TEXT,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "punting_team_id" INTEGER NOT NULL,
  "punting_team" TEXT NOT NULL,
  "punting_conference" TEXT,
  "receiving_team_id" INTEGER NOT NULL,
  "receiving_team" TEXT NOT NULL,
  "receiving_conference" TEXT,
  "period" INTEGER NOT NULL,
  "clock_ref_id" BIGINT NOT NULL,
  "down" INTEGER NOT NULL,
  "distance" INTEGER,
  "play_type" TEXT NOT NULL,
  "play_text" TEXT,
  "punter_id" TEXT,
  "punter" TEXT,
  "receiver_id" TEXT,
  "receiver" TEXT,
  "returner_id" TEXT,
  "returner" TEXT,
  "blocker_id" TEXT,
  "blocker" TEXT,
  "counts_as_punt" BOOLEAN,
  "counts_as_return" BOOLEAN,
  "start_yards_to_goal" INTEGER,
  "punt_yards" INTEGER,
  "return_yards" INTEGER,
  "returner_yards" INTEGER,
  "net_punt_yards" INTEGER,
  "kick_end_yardline" INTEGER,
  "end_yardline" INTEGER,
  "is_touchback" BOOLEAN,
  "is_fair_catch" BOOLEAN,
  "is_out_of_bounds" BOOLEAN,
  "is_downed" BOOLEAN,
  "is_blocked" BOOLEAN,
  "is_muffed" BOOLEAN,
  "is_return_touchdown" BOOLEAN,
  "is_receiving_team_turnover" BOOLEAN,
  "has_penalty" BOOLEAN,
  "parse_status" TEXT NOT NULL,
  CONSTRAINT "ck_punting_play_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_punting_play_parse_status_enum" CHECK ("parse_status" IN ('complete', 'partial'))
);

-- Source: PuntingPlayClock
CREATE TABLE "cfbd"."punting_play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "minutes" INTEGER NOT NULL,
  "seconds" INTEGER NOT NULL
);

-- Source: RecentResult
CREATE TABLE "cfbd"."recent_result" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "home_away" TEXT NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "venue_ref_id" BIGINT,
  "team_points" INTEGER,
  "opponent_points" INTEGER,
  "result" TEXT NOT NULL,
  CONSTRAINT "ck_recent_result_home_away_enum" CHECK ("home_away" IN ('home', 'away')),
  CONSTRAINT "ck_recent_result_result_enum" CHECK ("result" IN ('win', 'loss', 'tie', 'unknown'))
);

-- Source: RecentResult.opponent
CREATE TABLE "cfbd"."recent_result_opponent" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "name" TEXT NOT NULL,
  "id" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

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

-- Source: Recruit.hometownInfo
CREATE TABLE "cfbd"."recruit_hometown_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "fips_code" TEXT,
  "longitude" DOUBLE PRECISION,
  "latitude" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: ReturningProduction
CREATE TABLE "cfbd"."returning_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "total_passing_ppa" DOUBLE PRECISION NOT NULL,
  "total_receiving_ppa" DOUBLE PRECISION NOT NULL,
  "total_rushing_ppa" DOUBLE PRECISION NOT NULL,
  "percent_ppa" DOUBLE PRECISION NOT NULL,
  "percent_passing_ppa" DOUBLE PRECISION NOT NULL,
  "percent_receiving_ppa" DOUBLE PRECISION NOT NULL,
  "percent_rushing_ppa" DOUBLE PRECISION NOT NULL,
  "usage" DOUBLE PRECISION NOT NULL,
  "passing_usage" DOUBLE PRECISION NOT NULL,
  "receiving_usage" DOUBLE PRECISION NOT NULL,
  "rushing_usage" DOUBLE PRECISION NOT NULL
);

-- Source: RosterPlayer
CREATE TABLE "cfbd"."roster_player" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" TEXT NOT NULL,
  "first_name" TEXT NOT NULL,
  "last_name" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "height" DOUBLE PRECISION,
  "weight" INTEGER,
  "jersey" INTEGER,
  "year" INTEGER NOT NULL,
  "position" TEXT,
  "home_city" TEXT,
  "home_state" TEXT,
  "home_country" TEXT,
  "home_latitude" DOUBLE PRECISION,
  "home_longitude" DOUBLE PRECISION,
  "home_county_fips" TEXT
);

-- Source: RosterPlayer.recruitIds[]
CREATE TABLE "cfbd"."roster_player_recruit_ids" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_roster_player_recruit_ids_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: RushingDirectionProduction
CREATE TABLE "cfbd"."rushing_direction_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "carries" INTEGER NOT NULL,
  "yards" INTEGER NOT NULL,
  "yards_per_carry" DOUBLE PRECISION NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_total" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL
);

-- Source: RushingPlay
CREATE TABLE "cfbd"."rushing_play" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "play_id" TEXT NOT NULL,
  "drive_id" TEXT NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "offense_id" INTEGER NOT NULL,
  "offense" TEXT NOT NULL,
  "offense_conference" TEXT,
  "defense_id" INTEGER NOT NULL,
  "defense" TEXT NOT NULL,
  "defense_conference" TEXT,
  "period" INTEGER NOT NULL,
  "clock_ref_id" BIGINT NOT NULL,
  "down" INTEGER NOT NULL,
  "distance" INTEGER NOT NULL,
  "play_text" TEXT,
  "start_yardline" INTEGER NOT NULL,
  "start_yards_to_goal" INTEGER,
  "rusher_id" TEXT,
  "rusher" TEXT,
  "rush_direction" TEXT,
  "rushing_yards" INTEGER,
  "rusher_yards" INTEGER,
  "is_rushing_touchdown" BOOLEAN,
  "is_sack" BOOLEAN NOT NULL,
  "is_kneel" BOOLEAN NOT NULL,
  "is_team_rush" BOOLEAN NOT NULL,
  "attribution_status" TEXT NOT NULL,
  "direction_analysis_eligible" BOOLEAN NOT NULL,
  "parse_status" TEXT NOT NULL,
  "ppa" DOUBLE PRECISION,
  "success" BOOLEAN,
  CONSTRAINT "ck_rushing_play_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason')),
  CONSTRAINT "ck_rushing_play_rush_direction_enum" CHECK ("rush_direction" IN ('left', 'middle', 'right')),
  CONSTRAINT "ck_rushing_play_attribution_status_enum" CHECK ("attribution_status" IN ('individual', 'team', 'multi_carrier', 'unmatched', 'ambiguous', 'conflict', 'unlinked')),
  CONSTRAINT "ck_rushing_play_parse_status_enum" CHECK ("parse_status" IN ('complete', 'partial', 'invalid'))
);

-- Source: RushingPlayClock
CREATE TABLE "cfbd"."rushing_play_clock" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "minutes" INTEGER NOT NULL,
  "seconds" INTEGER NOT NULL
);

-- Source: ScheduleGame
CREATE TABLE "cfbd"."schedule_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "start_date" TIMESTAMPTZ,
  "start_time_tbd" BOOLEAN,
  "status" TEXT NOT NULL,
  "status_checked_at" TIMESTAMPTZ NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "conference_game" BOOLEAN,
  "venue_ref_id" BIGINT,
  "home_team_ref_id" BIGINT NOT NULL,
  "away_team_ref_id" BIGINT NOT NULL,
  "playoff_ref_id" BIGINT,
  "broadcasts_ref_id" BIGINT NOT NULL,
  "odds_ref_id" BIGINT NOT NULL,
  "watchability_score" DOUBLE PRECISION,
  CONSTRAINT "ck_schedule_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason', 'preseason')),
  CONSTRAINT "ck_schedule_game_status_enum" CHECK ("status" IN ('scheduled', 'in_progress', 'completed')),
  CONSTRAINT "ck_schedule_game_watchability_score_minimum" CHECK ("watchability_score" >= 0),
  CONSTRAINT "ck_schedule_game_watchability_score_maximum" CHECK ("watchability_score" <= 100)
);

-- Source: ScheduleWindow
CREATE TABLE "cfbd"."schedule_window" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "week" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "end_date" TIMESTAMPTZ NOT NULL,
  CONSTRAINT "ck_schedule_window_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason'))
);

-- Source: ScoreboardGame
CREATE TABLE "cfbd"."scoreboard_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "start_time_tbd" BOOLEAN NOT NULL,
  "tv" TEXT,
  "neutral_site" BOOLEAN NOT NULL,
  "conference_game" BOOLEAN NOT NULL,
  "status" TEXT NOT NULL,
  "period" INTEGER,
  "clock" TEXT,
  "situation" TEXT,
  "possession" TEXT,
  "last_play" TEXT,
  CONSTRAINT "ck_scoreboard_game_status_enum" CHECK ("status" IN ('scheduled', 'in_progress', 'completed'))
);

-- Source: ScoreboardGame.awayTeam
CREATE TABLE "cfbd"."scoreboard_game_away_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "win_probability" DOUBLE PRECISION,
  "points" INTEGER,
  "classification" TEXT,
  "conference" TEXT,
  "name" TEXT NOT NULL,
  "id" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  CONSTRAINT "ck_scoreboard_game_away_team_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: ScoreboardGame.awayTeam.lineScores[]
CREATE TABLE "cfbd"."scoreboard_game_away_team_line_scores" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_scoreboard_game_away_team_line_scores_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: ScoreboardGame.betting
CREATE TABLE "cfbd"."scoreboard_game_betting" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "away_moneyline" DOUBLE PRECISION,
  "home_moneyline" DOUBLE PRECISION,
  "over_under" DOUBLE PRECISION,
  "spread" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: ScoreboardGame.homeTeam
CREATE TABLE "cfbd"."scoreboard_game_home_team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "win_probability" DOUBLE PRECISION,
  "points" INTEGER,
  "classification" TEXT,
  "conference" TEXT,
  "name" TEXT NOT NULL,
  "id" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  CONSTRAINT "ck_scoreboard_game_home_team_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: ScoreboardGame.homeTeam.lineScores[]
CREATE TABLE "cfbd"."scoreboard_game_home_team_line_scores" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_scoreboard_game_home_team_line_scores_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: ScoreboardGame.venue
CREATE TABLE "cfbd"."scoreboard_game_venue" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "state" TEXT,
  "city" TEXT,
  "name" TEXT,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: ScoreboardGame.weather
CREATE TABLE "cfbd"."scoreboard_game_weather" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "wind_direction" DOUBLE PRECISION,
  "wind_speed" DOUBLE PRECISION,
  "description" TEXT,
  "temperature" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: SelectedOdds
CREATE TABLE "cfbd"."selected_odds" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "provider_id" INTEGER NOT NULL,
  "provider" TEXT NOT NULL,
  "spread" DOUBLE PRECISION,
  "over_under" DOUBLE PRECISION,
  "home_moneyline" DOUBLE PRECISION,
  "away_moneyline" DOUBLE PRECISION,
  CONSTRAINT "ck_selected_odds_provider_enum" CHECK ("provider" IN ('DraftKings', 'Bovada'))
);

-- Source: SeriesHistory
CREATE TABLE "cfbd"."series_history" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "home_team_id" INTEGER NOT NULL,
  "away_team_id" INTEGER NOT NULL,
  "meetings" INTEGER NOT NULL,
  "known_results" INTEGER NOT NULL,
  "unknown_results" INTEGER NOT NULL,
  "home_wins" INTEGER NOT NULL,
  "away_wins" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL,
  "first_season" INTEGER,
  "last_season" INTEGER,
  "latest_meeting_ref_id" BIGINT
);

-- Source: SeriesHistory.streak
CREATE TABLE "cfbd"."series_history_streak" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "wins" DOUBLE PRECISION NOT NULL,
  "team_id" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: SeriesMeeting
CREATE TABLE "cfbd"."series_meeting" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "start_date" TIMESTAMPTZ NOT NULL,
  "home_team_id" INTEGER NOT NULL,
  "home_team" TEXT NOT NULL,
  "away_team_id" INTEGER NOT NULL,
  "away_team" TEXT NOT NULL,
  "neutral_site" BOOLEAN NOT NULL,
  "venue_ref_id" BIGINT,
  "home_points" INTEGER,
  "away_points" INTEGER,
  "winner_team_id" INTEGER,
  "result" TEXT NOT NULL,
  CONSTRAINT "ck_series_meeting_result_enum" CHECK ("result" IN ('win', 'tie', 'unknown'))
);

-- Source: StatsByQuarter
CREATE TABLE "cfbd"."stats_by_quarter" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "total" DOUBLE PRECISION NOT NULL,
  "quarter1" DOUBLE PRECISION,
  "quarter2" DOUBLE PRECISION,
  "quarter3" DOUBLE PRECISION,
  "quarter4" DOUBLE PRECISION
);

-- Source: Team
CREATE TABLE "cfbd"."team" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER NOT NULL,
  "school" TEXT NOT NULL,
  "mascot" TEXT,
  "abbreviation" TEXT,
  "conference" TEXT,
  "division" TEXT,
  "classification" TEXT,
  "color" TEXT,
  "alternate_color" TEXT,
  "twitter" TEXT,
  "location_ref_id" BIGINT
);

-- Source: Team.alternateNames[]
CREATE TABLE "cfbd"."team_alternate_names" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_team_alternate_names_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: TeamATS
CREATE TABLE "cfbd"."team_ats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "games" INTEGER NOT NULL,
  "ats_wins" INTEGER NOT NULL,
  "ats_losses" INTEGER NOT NULL,
  "ats_pushes" INTEGER NOT NULL,
  "avg_cover_margin" DOUBLE PRECISION
);

-- Source: TeamConferenceAffiliation
CREATE TABLE "cfbd"."team_conference_affiliation" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference_id" INTEGER NOT NULL,
  "conference" TEXT NOT NULL,
  "conference_abbreviation" TEXT,
  "classification" TEXT,
  "conference_division" TEXT,
  "start_year" INTEGER NOT NULL,
  "end_year" INTEGER,
  CONSTRAINT "ck_team_conference_affiliation_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: TeamConferenceChange
CREATE TABLE "cfbd"."team_conference_change" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "from_conference_id" INTEGER NOT NULL,
  "from_conference" TEXT NOT NULL,
  "from_conference_abbreviation" TEXT,
  "from_classification" TEXT,
  "to_conference_id" INTEGER NOT NULL,
  "to_conference" TEXT NOT NULL,
  "to_conference_abbreviation" TEXT,
  "to_classification" TEXT,
  "effective_year" INTEGER NOT NULL,
  CONSTRAINT "ck_team_conference_change_from_classification_enum" CHECK ("from_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii')),
  CONSTRAINT "ck_team_conference_change_to_classification_enum" CHECK ("to_classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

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

-- Source: TeamElo
CREATE TABLE "cfbd"."team_elo" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "elo" INTEGER
);

-- Source: TeamExplosiveness
CREATE TABLE "cfbd"."team_explosiveness" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL
);

-- Source: TeamFieldPosition
CREATE TABLE "cfbd"."team_field_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "average_start" DOUBLE PRECISION NOT NULL,
  "average_starting_predicted_points" DOUBLE PRECISION NOT NULL
);

-- Source: TeamFPI
CREATE TABLE "cfbd"."team_fpi" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "fpi" DOUBLE PRECISION
);

-- Source: TeamFPI.efficiencies
CREATE TABLE "cfbd"."team_fpi_efficiencies" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams" DOUBLE PRECISION,
  "defense" DOUBLE PRECISION,
  "offense" DOUBLE PRECISION,
  "overall" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamFPI.resumeRanks
CREATE TABLE "cfbd"."team_fpi_resume_ranks" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_control" INTEGER,
  "remaining_strength_of_schedule" INTEGER,
  "strength_of_schedule" INTEGER,
  "average_win_probability" INTEGER,
  "fpi" INTEGER,
  "strength_of_record" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamGamePredictedPointsAdded
CREATE TABLE "cfbd"."team_game_predicted_points_added" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "opponent" TEXT NOT NULL,
  CONSTRAINT "ck_team_game_predicted_points_added_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: TeamGamePredictedPointsAdded.defense
CREATE TABLE "cfbd"."team_game_predicted_points_added_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "third_down" DOUBLE PRECISION NOT NULL,
  "second_down" DOUBLE PRECISION NOT NULL,
  "first_down" DOUBLE PRECISION NOT NULL,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "overall" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamGamePredictedPointsAdded.offense
CREATE TABLE "cfbd"."team_game_predicted_points_added_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "third_down" DOUBLE PRECISION NOT NULL,
  "second_down" DOUBLE PRECISION NOT NULL,
  "first_down" DOUBLE PRECISION NOT NULL,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "overall" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamHavoc
CREATE TABLE "cfbd"."team_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "front_seven" DOUBLE PRECISION NOT NULL,
  "db" DOUBLE PRECISION NOT NULL
);

-- Source: Team.logos[]
CREATE TABLE "cfbd"."team_logos" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_team_logos_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: TeamPassingGame
CREATE TABLE "cfbd"."team_passing_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_passing_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: TeamPassingSeason
CREATE TABLE "cfbd"."team_passing_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL
);

-- Source: TeamPPA
CREATE TABLE "cfbd"."team_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "plays" INTEGER NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT NOT NULL,
  "rushing_ref_id" BIGINT NOT NULL
);

-- Source: TeamPuntingGame
CREATE TABLE "cfbd"."team_punting_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "punting_ref_id" BIGINT NOT NULL,
  "returning_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_punting_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: TeamPuntingProduction
CREATE TABLE "cfbd"."team_punting_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "punts" INTEGER NOT NULL,
  "punt_yards_available" INTEGER NOT NULL,
  "punt_yards" INTEGER,
  "yards_per_punt" DOUBLE PRECISION,
  "longest_punt" INTEGER,
  "punts50_plus" INTEGER NOT NULL,
  "net_punt_yards_available" INTEGER NOT NULL,
  "net_punt_yards" INTEGER,
  "net_yards_per_punt" DOUBLE PRECISION,
  "touchbacks" INTEGER NOT NULL,
  "fair_catches" INTEGER NOT NULL,
  "out_of_bounds" INTEGER NOT NULL,
  "downed" INTEGER NOT NULL,
  "inside20" INTEGER NOT NULL,
  "blocked" INTEGER NOT NULL,
  "returns" INTEGER NOT NULL,
  "return_yards_available" INTEGER NOT NULL,
  "return_yards" INTEGER,
  "yards_per_return" DOUBLE PRECISION,
  "longest_return" INTEGER,
  "returns20_plus" INTEGER NOT NULL,
  "return_touchdowns" INTEGER NOT NULL,
  "muffs" INTEGER NOT NULL,
  "receiving_team_turnovers" INTEGER NOT NULL
);

-- Source: TeamPuntingSeason
CREATE TABLE "cfbd"."team_punting_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "punting_ref_id" BIGINT NOT NULL,
  "returning_ref_id" BIGINT NOT NULL
);

-- Source: TeamRecord
CREATE TABLE "cfbd"."team_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "games" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "ties" INTEGER NOT NULL
);

-- Source: TeamRecords
CREATE TABLE "cfbd"."team_records" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "classification" TEXT,
  "conference" TEXT NOT NULL,
  "division" TEXT NOT NULL,
  "expected_wins" DOUBLE PRECISION,
  "total_ref_id" BIGINT NOT NULL,
  "conference_games_ref_id" BIGINT NOT NULL,
  "home_games_ref_id" BIGINT NOT NULL,
  "away_games_ref_id" BIGINT NOT NULL,
  "neutral_site_games_ref_id" BIGINT NOT NULL,
  "regular_season_ref_id" BIGINT NOT NULL,
  "postseason_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_records_classification_enum" CHECK ("classification" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: TeamRecruitingRanking
CREATE TABLE "cfbd"."team_recruiting_ranking" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "rank" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "points" DOUBLE PRECISION NOT NULL
);

-- Source: TeamRushingGame
CREATE TABLE "cfbd"."team_rushing_game" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "game_id" INTEGER NOT NULL,
  "season" INTEGER NOT NULL,
  "week" INTEGER NOT NULL,
  "season_type" TEXT NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "opponent" TEXT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_rushing_game_season_type_enum" CHECK ("season_type" IN ('regular', 'postseason', 'both', 'allstar', 'spring_regular', 'spring_postseason'))
);

-- Source: TeamRushingProduction
CREATE TABLE "cfbd"."team_rushing_production" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "attempts" INTEGER NOT NULL,
  "rushing_yards_available" INTEGER NOT NULL,
  "total_rushing_yards" INTEGER,
  "yards_per_carry" DOUBLE PRECISION,
  "individual_attempts" INTEGER NOT NULL,
  "unattributed_attempts" INTEGER NOT NULL,
  "sacks" INTEGER NOT NULL,
  "kneels" INTEGER NOT NULL,
  "team_rushes" INTEGER NOT NULL,
  "multi_carrier_attempts" INTEGER NOT NULL,
  "direction_eligible_attempts" INTEGER NOT NULL,
  "direction_available_attempts" INTEGER NOT NULL,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_total" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION NOT NULL,
  "explosiveness" DOUBLE PRECISION NOT NULL,
  "touchdown_status_available" INTEGER NOT NULL,
  "rushing_touchdowns" INTEGER NOT NULL
);

-- Source: TeamRushingProduction.directions
CREATE TABLE "cfbd"."team_rushing_production_directions" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "unknown_ref_id" BIGINT NOT NULL,
  "right_ref_id" BIGINT NOT NULL,
  "middle_ref_id" BIGINT NOT NULL,
  "left_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamRushingSeason
CREATE TABLE "cfbd"."team_rushing_season" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL
);

-- Source: TeamRushingStats
CREATE TABLE "cfbd"."team_rushing_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "power_success" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_average" DOUBLE PRECISION NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_average" DOUBLE PRECISION NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "open_field_yards_average" DOUBLE PRECISION NOT NULL
);

-- Source: TeamScoringOpportunities
CREATE TABLE "cfbd"."team_scoring_opportunities" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "opportunities" INTEGER NOT NULL,
  "points" INTEGER NOT NULL,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL
);

-- Source: TeamSeasonAdvancedStats
CREATE TABLE "cfbd"."team_season_advanced_stats" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.defense
CREATE TABLE "cfbd"."team_season_advanced_stats_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL,
  "total_opportunies" INTEGER NOT NULL,
  "open_field_yards_total" INTEGER NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "power_rush_attempts" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.defense.fieldPosition
CREATE TABLE "cfbd"."team_season_advanced_stats_defense_field_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "average_predicted_points" DOUBLE PRECISION,
  "average_start" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.defense.havoc
CREATE TABLE "cfbd"."team_season_advanced_stats_defense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.defense.passingDowns
CREATE TABLE "cfbd"."team_season_advanced_stats_defense_passing_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.defense.passingPlays
CREATE TABLE "cfbd"."team_season_advanced_stats_defense_passing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.defense.rushingPlays
CREATE TABLE "cfbd"."team_season_advanced_stats_defense_rushing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.defense.standardDowns
CREATE TABLE "cfbd"."team_season_advanced_stats_defense_standard_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.offense
CREATE TABLE "cfbd"."team_season_advanced_stats_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "points_per_opportunity" DOUBLE PRECISION NOT NULL,
  "total_opportunies" INTEGER NOT NULL,
  "open_field_yards_total" INTEGER NOT NULL,
  "open_field_yards" DOUBLE PRECISION NOT NULL,
  "second_level_yards_total" INTEGER NOT NULL,
  "second_level_yards" DOUBLE PRECISION NOT NULL,
  "line_yards_total" INTEGER NOT NULL,
  "line_yards" DOUBLE PRECISION NOT NULL,
  "stuff_rate" DOUBLE PRECISION NOT NULL,
  "power_success" DOUBLE PRECISION,
  "power_rush_attempts" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "drives" INTEGER NOT NULL,
  "plays" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.offense.fieldPosition
CREATE TABLE "cfbd"."team_season_advanced_stats_offense_field_position" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "average_predicted_points" DOUBLE PRECISION,
  "average_start" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.offense.havoc
CREATE TABLE "cfbd"."team_season_advanced_stats_offense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.offense.passingDowns
CREATE TABLE "cfbd"."team_season_advanced_stats_offense_passing_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.offense.passingPlays
CREATE TABLE "cfbd"."team_season_advanced_stats_offense_passing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.offense.rushingPlays
CREATE TABLE "cfbd"."team_season_advanced_stats_offense_rushing_plays" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "total_ppa" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonAdvancedStats.offense.standardDowns
CREATE TABLE "cfbd"."team_season_advanced_stats_offense_standard_downs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "explosiveness" DOUBLE PRECISION,
  "success_rate" DOUBLE PRECISION NOT NULL,
  "ppa" DOUBLE PRECISION NOT NULL,
  "rate" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonOverview
CREATE TABLE "cfbd"."team_season_overview" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "advanced_ref_id" BIGINT NOT NULL,
  "passing_ref_id" BIGINT,
  "rushing_ref_id" BIGINT,
  "stat_rankings_ref_id" BIGINT,
  "season" INTEGER NOT NULL,
  "team_id" INTEGER NOT NULL,
  "team" TEXT NOT NULL
);

-- Source: TeamSeasonOverviewError
CREATE TABLE "cfbd"."team_season_overview_error" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "message" TEXT NOT NULL
);

-- Source: TeamSeasonOverview.players
CREATE TABLE "cfbd"."team_season_overview_players" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonOverview.ratings
CREATE TABLE "cfbd"."team_season_overview_ratings" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "srs_ref_id" BIGINT,
  "elo" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonOverview.ratings.core
CREATE TABLE "cfbd"."team_season_overview_ratings_core" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonOverview.ratings.fpi
CREATE TABLE "cfbd"."team_season_overview_ratings_fpi" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonOverview.ratings.sp
CREATE TABLE "cfbd"."team_season_overview_ratings_sp" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "special_teams_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonOverview.record
CREATE TABLE "cfbd"."team_season_overview_record" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "ties" INTEGER NOT NULL,
  "losses" INTEGER NOT NULL,
  "wins" INTEGER NOT NULL,
  "games" INTEGER NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonPlayerPpa
CREATE TABLE "cfbd"."team_season_player_ppa" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT,
  "position" TEXT,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "average_ppa_ref_id" BIGINT NOT NULL,
  "total_ppa_ref_id" BIGINT NOT NULL
);

-- Source: TeamSeasonPlayerPpaValues
CREATE TABLE "cfbd"."team_season_player_ppa_values" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "all" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing_downs" DOUBLE PRECISION
);

-- Source: TeamSeasonPlayerUsage
CREATE TABLE "cfbd"."team_season_player_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "id" TEXT NOT NULL,
  "name" TEXT,
  "position" TEXT,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL
);

-- Source: TeamSeasonPlayerUsage.usage
CREATE TABLE "cfbd"."team_season_player_usage_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "third_down" DOUBLE PRECISION,
  "second_down" DOUBLE PRECISION,
  "first_down" DOUBLE PRECISION,
  "rush" DOUBLE PRECISION,
  "pass" DOUBLE PRECISION,
  "overall" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonPredictedPointsAdded
CREATE TABLE "cfbd"."team_season_predicted_points_added" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "conference" TEXT NOT NULL,
  "team" TEXT NOT NULL
);

-- Source: TeamSeasonPredictedPointsAdded.defense
CREATE TABLE "cfbd"."team_season_predicted_points_added_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "third_down" DOUBLE PRECISION NOT NULL,
  "second_down" DOUBLE PRECISION NOT NULL,
  "first_down" DOUBLE PRECISION NOT NULL,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "overall" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonPredictedPointsAdded.defense.cumulative
CREATE TABLE "cfbd"."team_season_predicted_points_added_defense_cumulative" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonPredictedPointsAdded.offense
CREATE TABLE "cfbd"."team_season_predicted_points_added_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "third_down" DOUBLE PRECISION NOT NULL,
  "second_down" DOUBLE PRECISION NOT NULL,
  "first_down" DOUBLE PRECISION NOT NULL,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "overall" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonPredictedPointsAdded.offense.cumulative
CREATE TABLE "cfbd"."team_season_predicted_points_added_offense_cumulative" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rushing" DOUBLE PRECISION NOT NULL,
  "passing" DOUBLE PRECISION NOT NULL,
  "total" DOUBLE PRECISION NOT NULL,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSeasonRankedRating
CREATE TABLE "cfbd"."team_season_ranked_rating" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rating" DOUBLE PRECISION,
  "rank" INTEGER
);

-- Source: TeamSeasonStatRankings
CREATE TABLE "cfbd"."team_season_stat_rankings" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team_id" DOUBLE PRECISION NOT NULL,
  "season" DOUBLE PRECISION NOT NULL,
  "division" TEXT NOT NULL,
  "division_team_count" DOUBLE PRECISION NOT NULL,
  "calculated_at" TEXT NOT NULL,
  "expires_at" TEXT NOT NULL,
  "source_updated_at" TEXT NOT NULL,
  "offense_ref_id" BIGINT NOT NULL,
  "defense_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_team_season_stat_rankings_division_enum" CHECK ("division" IN ('fbs', 'fcs', 'ii', 'ii/iii', 'iii'))
);

-- Source: TeamSP
CREATE TABLE "cfbd"."team_sp" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER,
  "second_order_wins" DOUBLE PRECISION,
  "sos" DOUBLE PRECISION
);

-- Source: TeamSP.defense
CREATE TABLE "cfbd"."team_sp_defense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success" DOUBLE PRECISION,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSP.defense.havoc
CREATE TABLE "cfbd"."team_sp_defense_havoc" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "db" DOUBLE PRECISION,
  "front_seven" DOUBLE PRECISION,
  "total" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSP.offense
CREATE TABLE "cfbd"."team_sp_offense" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "pace" DOUBLE PRECISION,
  "run_rate" DOUBLE PRECISION,
  "passing_downs" DOUBLE PRECISION,
  "standard_downs" DOUBLE PRECISION,
  "passing" DOUBLE PRECISION,
  "rushing" DOUBLE PRECISION,
  "explosiveness" DOUBLE PRECISION,
  "success" DOUBLE PRECISION,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSP.specialTeams
CREATE TABLE "cfbd"."team_sp_special_teams" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rating" DOUBLE PRECISION,
  "parent_row_id" BIGINT NOT NULL
);

-- Source: TeamSRS
CREATE TABLE "cfbd"."team_srs" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT,
  "division" TEXT,
  "rating" DOUBLE PRECISION NOT NULL,
  "ranking" INTEGER
);

-- Source: TeamStat
CREATE TABLE "cfbd"."team_stat" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "season" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "conference" TEXT NOT NULL,
  "stat_name" TEXT NOT NULL,
  "stat_value" JSONB NOT NULL
);

-- Source: TeamStatRank
CREATE TABLE "cfbd"."team_stat_rank" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "rank" DOUBLE PRECISION NOT NULL,
  "population" DOUBLE PRECISION NOT NULL,
  "tied" BOOLEAN NOT NULL,
  "percentile" DOUBLE PRECISION NOT NULL
);

-- Source: TeamSuccessRates
CREATE TABLE "cfbd"."team_success_rates" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "team" TEXT NOT NULL,
  "overall_ref_id" BIGINT NOT NULL,
  "standard_downs_ref_id" BIGINT NOT NULL,
  "passing_downs_ref_id" BIGINT NOT NULL
);

-- Source: TeamTalent
CREATE TABLE "cfbd"."team_talent" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "year" INTEGER NOT NULL,
  "team" TEXT NOT NULL,
  "talent" DOUBLE PRECISION NOT NULL
);

-- Source: UserFeatureAccess
CREATE TABLE "cfbd"."user_feature_access" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "adjusted_metrics" BOOLEAN NOT NULL,
  "weather" BOOLEAN NOT NULL,
  "scoreboard" BOOLEAN NOT NULL,
  "live_play_by_play" BOOLEAN NOT NULL,
  "graph_ql" BOOLEAN NOT NULL
);

-- Source: UserInfo
CREATE TABLE "cfbd"."user_info" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "patron_level" DOUBLE PRECISION NOT NULL,
  "tier_name" TEXT NOT NULL,
  "monthly_limit" DOUBLE PRECISION,
  "remaining_calls" DOUBLE PRECISION,
  "used_calls" DOUBLE PRECISION,
  "reset_at" TEXT NOT NULL,
  "shared_pool" BOOLEAN NOT NULL,
  "features_ref_id" BIGINT NOT NULL
);

-- Source: UserInfo.products[]
CREATE TABLE "cfbd"."user_info_products" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "position" INTEGER NOT NULL,
  "value" TEXT NOT NULL,
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  CONSTRAINT "uq_user_info_products_parent_position" UNIQUE ("parent_row_id", "collection_position")
);

-- Source: UserUsage
CREATE TABLE "cfbd"."user_usage" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "window_ref_id" BIGINT NOT NULL,
  "api" TEXT NOT NULL,
  "totals_ref_id" BIGINT NOT NULL,
  CONSTRAINT "ck_user_usage_api_enum" CHECK ("api" IN ('all', 'cfb', 'cbb'))
);

-- Source: UserUsageEndpoint
CREATE TABLE "cfbd"."user_usage_endpoint" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "api" TEXT NOT NULL,
  "endpoint" TEXT NOT NULL,
  "requests" DOUBLE PRECISION NOT NULL,
  "last_used_at" TEXT NOT NULL,
  CONSTRAINT "ck_user_usage_endpoint_api_enum" CHECK ("api" IN ('all', 'cfb', 'cbb'))
);

-- Source: UserUsageRecentRequest
CREATE TABLE "cfbd"."user_usage_recent_request" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "api" TEXT NOT NULL,
  "endpoint" TEXT NOT NULL,
  "requested_at" TEXT NOT NULL,
  CONSTRAINT "ck_user_usage_recent_request_api_enum" CHECK ("api" IN ('all', 'cfb', 'cbb'))
);

-- Source: UserUsageTotals
CREATE TABLE "cfbd"."user_usage_totals" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "requests" DOUBLE PRECISION NOT NULL,
  "cfb_requests" DOUBLE PRECISION NOT NULL,
  "cbb_requests" DOUBLE PRECISION NOT NULL,
  "unique_endpoints" DOUBLE PRECISION NOT NULL
);

-- Source: UserUsageWindow
CREATE TABLE "cfbd"."user_usage_window" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "start" TEXT NOT NULL,
  "end" TEXT NOT NULL
);

-- Source: Venue
CREATE TABLE "cfbd"."venue" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "id" INTEGER,
  "name" TEXT,
  "city" TEXT,
  "state" TEXT,
  "zip" TEXT,
  "country_code" TEXT,
  "timezone" TEXT,
  "latitude" DOUBLE PRECISION,
  "longitude" DOUBLE PRECISION,
  "elevation" TEXT,
  "capacity" INTEGER,
  "construction_year" INTEGER,
  "grass" BOOLEAN,
  "dome" BOOLEAN
);

-- Source: derived:CoachProfile.wikidataId
CREATE TABLE "cfbd"."wikidata_entity" (
  "wikidata_id" TEXT NOT NULL,
  CONSTRAINT "pk_wikidata_entity_wikidata_id" PRIMARY KEY ("wikidata_id")
);

-- Normalized array: team_season_overview_players.usage
CREATE TABLE "cfbd"."link_team_season_overview_players_usage" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_team_season_overview_players_usage_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: team_season_overview_players.ppa
CREATE TABLE "cfbd"."link_team_season_overview_players_ppa" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_team_season_overview_players_ppa_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: matchup.games
CREATE TABLE "cfbd"."link_matchup_games" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_matchup_games_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: poll.ranks
CREATE TABLE "cfbd"."link_poll_ranks" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_poll_ranks_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: poll_week.polls
CREATE TABLE "cfbd"."link_poll_week_polls" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_poll_week_polls_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: playoff_matchup.slots
CREATE TABLE "cfbd"."link_playoff_matchup_slots" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_playoff_matchup_slots_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: playoff_round_record.matchups
CREATE TABLE "cfbd"."link_playoff_round_record_matchups" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_playoff_round_record_matchups_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: cfp_playoff.participants
CREATE TABLE "cfbd"."link_cfp_playoff_participants" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_cfp_playoff_participants_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: cfp_playoff.rounds
CREATE TABLE "cfbd"."link_cfp_playoff_rounds" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_cfp_playoff_rounds_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: player_search_result.teamStints
CREATE TABLE "cfbd"."link_player_search_result_team_stints" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_player_search_result_team_stints_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: player_season_overview_category.stats
CREATE TABLE "cfbd"."link_player_season_overview_category_stats" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_player_season_overview_category_stats_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: player_season_overview_box_score_stats.categories
CREATE TABLE "cfbd"."link_player_season_overview_box_score_stats_categories" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_player_season_overview_box_score_stats_categor_5eb96e4b" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: live_game_drive.plays
CREATE TABLE "cfbd"."link_live_game_drive_plays" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_live_game_drive_plays_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: live_game.teams
CREATE TABLE "cfbd"."link_live_game_teams" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_live_game_teams_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: live_game.drives
CREATE TABLE "cfbd"."link_live_game_drives" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_live_game_drives_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: betting_game.lines
CREATE TABLE "cfbd"."link_betting_game_lines" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_betting_game_lines_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: user_usage.topEndpoints
CREATE TABLE "cfbd"."link_user_usage_top_endpoints" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_user_usage_top_endpoints_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: user_usage.recentRequests
CREATE TABLE "cfbd"."link_user_usage_recent_requests" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_user_usage_recent_requests_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_team_stats_team.stats
CREATE TABLE "cfbd"."link_game_team_stats_team_stats" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_team_stats_team_stats_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_team_stats.teams
CREATE TABLE "cfbd"."link_game_team_stats_teams" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_team_stats_teams_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_player_stat_types.athletes
CREATE TABLE "cfbd"."link_game_player_stat_types_athletes" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_player_stat_types_athletes_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_player_stat_categories.types
CREATE TABLE "cfbd"."link_game_player_stat_categories_types" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_player_stat_categories_types_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_player_stats_team.categories
CREATE TABLE "cfbd"."link_game_player_stats_team_categories" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_player_stats_team_categories_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_player_stats.teams
CREATE TABLE "cfbd"."link_game_player_stats_teams" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_player_stats_teams_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: preview_section_preview_broadcast_array.data
CREATE TABLE "cfbd"."link_preview_section_preview_broadcast_array_data" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_preview_section_preview_broadcast_array_data_p_5320035b" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: game_schedule.games
CREATE TABLE "cfbd"."link_game_schedule_games" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_game_schedule_games_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: preview_section_preview_key_player_array.data
CREATE TABLE "cfbd"."link_preview_section_preview_key_player_array_data" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_preview_section_preview_key_player_array_data__0657496e" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: preview_section_recent_result_array.data
CREATE TABLE "cfbd"."link_preview_section_recent_result_array_data" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_preview_section_recent_result_array_data_paren_d831e63a" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: series_history.recentMeetings
CREATE TABLE "cfbd"."link_series_history_recent_meetings" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_series_history_recent_meetings_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: preview_section_preview_player_wepa_array.data
CREATE TABLE "cfbd"."link_preview_section_preview_player_wepa_array_data" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_preview_section_preview_player_wepa_array_data_d3781c32" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: preview_section_preview_kicker_paar_array.data
CREATE TABLE "cfbd"."link_preview_section_preview_kicker_paar_array_data" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_preview_section_preview_kicker_paar_array_data_0000055f" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: coach.seasons
CREATE TABLE "cfbd"."link_coach_seasons" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_coach_seasons_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.rushingAdvanced
CREATE TABLE "cfbd"."link_advanced_box_score_teams_rushing_advanced" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_rushing_advanced_pare_08d73101" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.passing
CREATE TABLE "cfbd"."link_advanced_box_score_teams_passing" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_passing_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.fieldPosition
CREATE TABLE "cfbd"."link_advanced_box_score_teams_field_position" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_field_position_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.scoringOpportunities
CREATE TABLE "cfbd"."link_advanced_box_score_teams_scoring_opportunities" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_scoring_opportunities_2199060e" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.havoc
CREATE TABLE "cfbd"."link_advanced_box_score_teams_havoc" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_havoc_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.rushing
CREATE TABLE "cfbd"."link_advanced_box_score_teams_rushing" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_rushing_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.explosiveness
CREATE TABLE "cfbd"."link_advanced_box_score_teams_explosiveness" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_explosiveness_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.successRates
CREATE TABLE "cfbd"."link_advanced_box_score_teams_success_rates" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_success_rates_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.cumulativePpa
CREATE TABLE "cfbd"."link_advanced_box_score_teams_cumulative_ppa" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_cumulative_ppa_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_teams.ppa
CREATE TABLE "cfbd"."link_advanced_box_score_teams_ppa" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_teams_ppa_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_players.ppa
CREATE TABLE "cfbd"."link_advanced_box_score_players_ppa" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_players_ppa_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_players.usage
CREATE TABLE "cfbd"."link_advanced_box_score_players_usage" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_players_usage_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_players.rushing
CREATE TABLE "cfbd"."link_advanced_box_score_players_rushing" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_players_rushing_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

-- Normalized array: advanced_box_score_players.passing
CREATE TABLE "cfbd"."link_advanced_box_score_players_passing" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_advanced_box_score_players_passing_parent_position" PRIMARY KEY ("parent_row_id", "collection_position")
);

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

-- Indexes for emitted foreign keys.
CREATE INDEX "ix_adjusted_team_metrics_epa_parent_row_id" ON "cfbd"."adjusted_team_metrics_epa" ("parent_row_id");
CREATE INDEX "ix_adjusted_team_metrics_epa_allowed_parent_row_id" ON "cfbd"."adjusted_team_metrics_epa_allowed" ("parent_row_id");
CREATE INDEX "ix_adjusted_team_metrics_success_rate_parent_row_id" ON "cfbd"."adjusted_team_metrics_success_rate" ("parent_row_id");
CREATE INDEX "ix_adjusted_team_metrics_success_rate_allowed_parent_row_id" ON "cfbd"."adjusted_team_metrics_success_rate_allowed" ("parent_row_id");
CREATE INDEX "ix_adjusted_team_metrics_rushing_parent_row_id" ON "cfbd"."adjusted_team_metrics_rushing" ("parent_row_id");
CREATE INDEX "ix_adjusted_team_metrics_rushing_allowed_parent_row_id" ON "cfbd"."adjusted_team_metrics_rushing_allowed" ("parent_row_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_ppa_ref_id" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("ppa_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_succe_f4bc8038" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("success_rate_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_explo_ea7e24e9" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("explosiveness_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_stand_fade8ca8" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("standard_downs_success_rate_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_passi_d3043031" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("passing_downs_success_rate_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_passi_83ef1e95" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("passing_plays_ppa_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_rushi_91474cc1" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("rushing_plays_ppa_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_passi_6c044bac" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("passing_plays_explosiveness_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_rushi_c6cf5541" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("rushing_plays_explosiveness_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_line__e4d1bd6e" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("line_yards_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_secon_1dfc0bbc" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("second_level_yards_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_open__c5c5176f" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("open_field_yards_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_stuff_6c2eed5e" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("stuff_rate_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_power_516b90a9" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("power_success_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_havoc_1a63c9ea" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("havoc_total_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_havoc_7bf9db03" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("havoc_front_seven_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_havoc_e5832e6c" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("havoc_db_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_point_c8859592" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("points_per_opportunity_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_field_0b4ccd10" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("field_position_average_start_ref_id");
CREATE INDEX "ix_record_stat_metric_key_team_stat_rank_or_null_field_64e1aa96" ON "cfbd"."record_stat_metric_key_team_stat_rank_or_null" ("field_position_average_predicted_points_ref_id");
CREATE INDEX "ix_team_season_stat_rankings_offense_ref_id" ON "cfbd"."team_season_stat_rankings" ("offense_ref_id");
CREATE INDEX "ix_team_season_stat_rankings_defense_ref_id" ON "cfbd"."team_season_stat_rankings" ("defense_ref_id");
CREATE INDEX "ix_team_season_advanced_stats_offense_parent_row_id" ON "cfbd"."team_season_advanced_stats_offense" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_offense_passing_plays_pa_1b7625be" ON "cfbd"."team_season_advanced_stats_offense_passing_plays" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_offense_rushing_plays_pa_94a1d259" ON "cfbd"."team_season_advanced_stats_offense_rushing_plays" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_offense_passing_downs_pa_5c9f77af" ON "cfbd"."team_season_advanced_stats_offense_passing_downs" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_offense_standard_downs_p_b183ed61" ON "cfbd"."team_season_advanced_stats_offense_standard_downs" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_offense_havoc_parent_row_id" ON "cfbd"."team_season_advanced_stats_offense_havoc" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_offense_field_position_p_f1ca6e2a" ON "cfbd"."team_season_advanced_stats_offense_field_position" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_defense_parent_row_id" ON "cfbd"."team_season_advanced_stats_defense" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_defense_passing_plays_pa_d4b712f9" ON "cfbd"."team_season_advanced_stats_defense_passing_plays" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_defense_rushing_plays_pa_f4d5fe8a" ON "cfbd"."team_season_advanced_stats_defense_rushing_plays" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_defense_passing_downs_pa_7804c572" ON "cfbd"."team_season_advanced_stats_defense_passing_downs" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_defense_standard_downs_p_1c46f70e" ON "cfbd"."team_season_advanced_stats_defense_standard_downs" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_defense_havoc_parent_row_id" ON "cfbd"."team_season_advanced_stats_defense_havoc" ("parent_row_id");
CREATE INDEX "ix_team_season_advanced_stats_defense_field_position_p_ac85ed80" ON "cfbd"."team_season_advanced_stats_defense_field_position" ("parent_row_id");
CREATE INDEX "ix_team_season_player_ppa_average_ppa_ref_id" ON "cfbd"."team_season_player_ppa" ("average_ppa_ref_id");
CREATE INDEX "ix_team_season_player_ppa_total_ppa_ref_id" ON "cfbd"."team_season_player_ppa" ("total_ppa_ref_id");
CREATE INDEX "ix_team_season_player_usage_usage_parent_row_id" ON "cfbd"."team_season_player_usage_usage" ("parent_row_id");
CREATE INDEX "ix_passing_locations_short_left_ref_id" ON "cfbd"."passing_locations" ("short_left_ref_id");
CREATE INDEX "ix_passing_locations_short_middle_ref_id" ON "cfbd"."passing_locations" ("short_middle_ref_id");
CREATE INDEX "ix_passing_locations_short_right_ref_id" ON "cfbd"."passing_locations" ("short_right_ref_id");
CREATE INDEX "ix_passing_locations_deep_left_ref_id" ON "cfbd"."passing_locations" ("deep_left_ref_id");
CREATE INDEX "ix_passing_locations_deep_middle_ref_id" ON "cfbd"."passing_locations" ("deep_middle_ref_id");
CREATE INDEX "ix_passing_locations_deep_right_ref_id" ON "cfbd"."passing_locations" ("deep_right_ref_id");
CREATE INDEX "ix_passing_locations_unknown_ref_id" ON "cfbd"."passing_locations" ("unknown_ref_id");
CREATE INDEX "ix_passing_production_locations_ref_id" ON "cfbd"."passing_production" ("locations_ref_id");
CREATE INDEX "ix_team_passing_season_offense_ref_id" ON "cfbd"."team_passing_season" ("offense_ref_id");
CREATE INDEX "ix_team_passing_season_defense_ref_id" ON "cfbd"."team_passing_season" ("defense_ref_id");
CREATE INDEX "ix_team_rushing_production_directions_parent_row_id" ON "cfbd"."team_rushing_production_directions" ("parent_row_id");
CREATE INDEX "ix_team_rushing_production_directions_unknown_ref_id" ON "cfbd"."team_rushing_production_directions" ("unknown_ref_id");
CREATE INDEX "ix_team_rushing_production_directions_right_ref_id" ON "cfbd"."team_rushing_production_directions" ("right_ref_id");
CREATE INDEX "ix_team_rushing_production_directions_middle_ref_id" ON "cfbd"."team_rushing_production_directions" ("middle_ref_id");
CREATE INDEX "ix_team_rushing_production_directions_left_ref_id" ON "cfbd"."team_rushing_production_directions" ("left_ref_id");
CREATE INDEX "ix_team_rushing_season_offense_ref_id" ON "cfbd"."team_rushing_season" ("offense_ref_id");
CREATE INDEX "ix_team_rushing_season_defense_ref_id" ON "cfbd"."team_rushing_season" ("defense_ref_id");
CREATE INDEX "ix_team_season_overview_advanced_ref_id" ON "cfbd"."team_season_overview" ("advanced_ref_id");
CREATE INDEX "ix_team_season_overview_passing_ref_id" ON "cfbd"."team_season_overview" ("passing_ref_id");
CREATE INDEX "ix_team_season_overview_rushing_ref_id" ON "cfbd"."team_season_overview" ("rushing_ref_id");
CREATE INDEX "ix_team_season_overview_stat_rankings_ref_id" ON "cfbd"."team_season_overview" ("stat_rankings_ref_id");
CREATE INDEX "ix_team_season_overview_players_parent_row_id" ON "cfbd"."team_season_overview_players" ("parent_row_id");
CREATE INDEX "ix_team_season_overview_record_parent_row_id" ON "cfbd"."team_season_overview_record" ("parent_row_id");
CREATE INDEX "ix_team_season_overview_ratings_parent_row_id" ON "cfbd"."team_season_overview_ratings" ("parent_row_id");
CREATE INDEX "ix_team_season_overview_ratings_srs_ref_id" ON "cfbd"."team_season_overview_ratings" ("srs_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_sp_parent_row_id" ON "cfbd"."team_season_overview_ratings_sp" ("parent_row_id");
CREATE INDEX "ix_team_season_overview_ratings_sp_special_teams_ref_id" ON "cfbd"."team_season_overview_ratings_sp" ("special_teams_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_sp_defense_ref_id" ON "cfbd"."team_season_overview_ratings_sp" ("defense_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_sp_offense_ref_id" ON "cfbd"."team_season_overview_ratings_sp" ("offense_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_sp_overall_ref_id" ON "cfbd"."team_season_overview_ratings_sp" ("overall_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_core_parent_row_id" ON "cfbd"."team_season_overview_ratings_core" ("parent_row_id");
CREATE INDEX "ix_team_season_overview_ratings_core_defense_ref_id" ON "cfbd"."team_season_overview_ratings_core" ("defense_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_core_offense_ref_id" ON "cfbd"."team_season_overview_ratings_core" ("offense_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_core_overall_ref_id" ON "cfbd"."team_season_overview_ratings_core" ("overall_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_fpi_parent_row_id" ON "cfbd"."team_season_overview_ratings_fpi" ("parent_row_id");
CREATE INDEX "ix_team_season_overview_ratings_fpi_special_teams_ref_id" ON "cfbd"."team_season_overview_ratings_fpi" ("special_teams_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_fpi_defense_ref_id" ON "cfbd"."team_season_overview_ratings_fpi" ("defense_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_fpi_offense_ref_id" ON "cfbd"."team_season_overview_ratings_fpi" ("offense_ref_id");
CREATE INDEX "ix_team_season_overview_ratings_fpi_overall_ref_id" ON "cfbd"."team_season_overview_ratings_fpi" ("overall_ref_id");
CREATE INDEX "ix_team_location_ref_id" ON "cfbd"."team" ("location_ref_id");
CREATE INDEX "ix_team_alternate_names_parent_row_id" ON "cfbd"."team_alternate_names" ("parent_row_id");
CREATE INDEX "ix_team_logos_parent_row_id" ON "cfbd"."team_logos" ("parent_row_id");
CREATE INDEX "ix_roster_player_recruit_ids_parent_row_id" ON "cfbd"."roster_player_recruit_ids" ("parent_row_id");
CREATE INDEX "ix_player_season_success_rate_passing_ref_id" ON "cfbd"."player_season_success_rate" ("passing_ref_id");
CREATE INDEX "ix_player_season_success_rate_rushing_ref_id" ON "cfbd"."player_season_success_rate" ("rushing_ref_id");
CREATE INDEX "ix_player_game_success_rate_passing_ref_id" ON "cfbd"."player_game_success_rate" ("passing_ref_id");
CREATE INDEX "ix_player_game_success_rate_rushing_ref_id" ON "cfbd"."player_game_success_rate" ("rushing_ref_id");
CREATE INDEX "ix_advanced_season_stat_offense_parent_row_id" ON "cfbd"."advanced_season_stat_offense" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_offense_passing_plays_parent_row_id" ON "cfbd"."advanced_season_stat_offense_passing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_offense_rushing_plays_parent_row_id" ON "cfbd"."advanced_season_stat_offense_rushing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_offense_passing_downs_parent_row_id" ON "cfbd"."advanced_season_stat_offense_passing_downs" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_offense_standard_downs_parent_row_id" ON "cfbd"."advanced_season_stat_offense_standard_downs" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_offense_havoc_parent_row_id" ON "cfbd"."advanced_season_stat_offense_havoc" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_offense_field_position_parent_row_id" ON "cfbd"."advanced_season_stat_offense_field_position" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_defense_parent_row_id" ON "cfbd"."advanced_season_stat_defense" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_defense_passing_plays_parent_row_id" ON "cfbd"."advanced_season_stat_defense_passing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_defense_rushing_plays_parent_row_id" ON "cfbd"."advanced_season_stat_defense_rushing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_defense_passing_downs_parent_row_id" ON "cfbd"."advanced_season_stat_defense_passing_downs" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_defense_standard_downs_parent_row_id" ON "cfbd"."advanced_season_stat_defense_standard_downs" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_defense_havoc_parent_row_id" ON "cfbd"."advanced_season_stat_defense_havoc" ("parent_row_id");
CREATE INDEX "ix_advanced_season_stat_defense_field_position_parent_row_id" ON "cfbd"."advanced_season_stat_defense_field_position" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_offense_parent_row_id" ON "cfbd"."advanced_game_stat_offense" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_offense_passing_plays_parent_row_id" ON "cfbd"."advanced_game_stat_offense_passing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_offense_rushing_plays_parent_row_id" ON "cfbd"."advanced_game_stat_offense_rushing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_offense_passing_downs_parent_row_id" ON "cfbd"."advanced_game_stat_offense_passing_downs" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_offense_standard_downs_parent_row_id" ON "cfbd"."advanced_game_stat_offense_standard_downs" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_defense_parent_row_id" ON "cfbd"."advanced_game_stat_defense" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_defense_passing_plays_parent_row_id" ON "cfbd"."advanced_game_stat_defense_passing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_defense_rushing_plays_parent_row_id" ON "cfbd"."advanced_game_stat_defense_rushing_plays" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_defense_passing_downs_parent_row_id" ON "cfbd"."advanced_game_stat_defense_passing_downs" ("parent_row_id");
CREATE INDEX "ix_advanced_game_stat_defense_standard_downs_parent_row_id" ON "cfbd"."advanced_game_stat_defense_standard_downs" ("parent_row_id");
CREATE INDEX "ix_game_havoc_stats_offense_parent_row_id" ON "cfbd"."game_havoc_stats_offense" ("parent_row_id");
CREATE INDEX "ix_game_havoc_stats_defense_parent_row_id" ON "cfbd"."game_havoc_stats_defense" ("parent_row_id");
CREATE INDEX "ix_rushing_play_clock_ref_id" ON "cfbd"."rushing_play" ("clock_ref_id");
CREATE INDEX "ix_player_rushing_season_directions_parent_row_id" ON "cfbd"."player_rushing_season_directions" ("parent_row_id");
CREATE INDEX "ix_player_rushing_season_directions_unknown_ref_id" ON "cfbd"."player_rushing_season_directions" ("unknown_ref_id");
CREATE INDEX "ix_player_rushing_season_directions_right_ref_id" ON "cfbd"."player_rushing_season_directions" ("right_ref_id");
CREATE INDEX "ix_player_rushing_season_directions_middle_ref_id" ON "cfbd"."player_rushing_season_directions" ("middle_ref_id");
CREATE INDEX "ix_player_rushing_season_directions_left_ref_id" ON "cfbd"."player_rushing_season_directions" ("left_ref_id");
CREATE INDEX "ix_player_rushing_game_directions_parent_row_id" ON "cfbd"."player_rushing_game_directions" ("parent_row_id");
CREATE INDEX "ix_player_rushing_game_directions_unknown_ref_id" ON "cfbd"."player_rushing_game_directions" ("unknown_ref_id");
CREATE INDEX "ix_player_rushing_game_directions_right_ref_id" ON "cfbd"."player_rushing_game_directions" ("right_ref_id");
CREATE INDEX "ix_player_rushing_game_directions_middle_ref_id" ON "cfbd"."player_rushing_game_directions" ("middle_ref_id");
CREATE INDEX "ix_player_rushing_game_directions_left_ref_id" ON "cfbd"."player_rushing_game_directions" ("left_ref_id");
CREATE INDEX "ix_team_rushing_game_offense_ref_id" ON "cfbd"."team_rushing_game" ("offense_ref_id");
CREATE INDEX "ix_team_rushing_game_defense_ref_id" ON "cfbd"."team_rushing_game" ("defense_ref_id");
CREATE INDEX "ix_recruit_hometown_info_parent_row_id" ON "cfbd"."recruit_hometown_info" ("parent_row_id");
CREATE INDEX "ix_team_sp_offense_parent_row_id" ON "cfbd"."team_sp_offense" ("parent_row_id");
CREATE INDEX "ix_team_sp_defense_parent_row_id" ON "cfbd"."team_sp_defense" ("parent_row_id");
CREATE INDEX "ix_team_sp_defense_havoc_parent_row_id" ON "cfbd"."team_sp_defense_havoc" ("parent_row_id");
CREATE INDEX "ix_team_sp_special_teams_parent_row_id" ON "cfbd"."team_sp_special_teams" ("parent_row_id");
CREATE INDEX "ix_conference_sp_offense_parent_row_id" ON "cfbd"."conference_sp_offense" ("parent_row_id");
CREATE INDEX "ix_conference_sp_defense_parent_row_id" ON "cfbd"."conference_sp_defense" ("parent_row_id");
CREATE INDEX "ix_conference_sp_defense_havoc_parent_row_id" ON "cfbd"."conference_sp_defense_havoc" ("parent_row_id");
CREATE INDEX "ix_conference_sp_special_teams_parent_row_id" ON "cfbd"."conference_sp_special_teams" ("parent_row_id");
CREATE INDEX "ix_team_fpi_resume_ranks_parent_row_id" ON "cfbd"."team_fpi_resume_ranks" ("parent_row_id");
CREATE INDEX "ix_team_fpi_efficiencies_parent_row_id" ON "cfbd"."team_fpi_efficiencies" ("parent_row_id");
CREATE INDEX "ix_punting_play_clock_ref_id" ON "cfbd"."punting_play" ("clock_ref_id");
CREATE INDEX "ix_player_punting_season_punting_ref_id" ON "cfbd"."player_punting_season" ("punting_ref_id");
CREATE INDEX "ix_player_punting_season_returning_ref_id" ON "cfbd"."player_punting_season" ("returning_ref_id");
CREATE INDEX "ix_player_punting_game_punting_ref_id" ON "cfbd"."player_punting_game" ("punting_ref_id");
CREATE INDEX "ix_player_punting_game_returning_ref_id" ON "cfbd"."player_punting_game" ("returning_ref_id");
CREATE INDEX "ix_team_punting_season_punting_ref_id" ON "cfbd"."team_punting_season" ("punting_ref_id");
CREATE INDEX "ix_team_punting_season_returning_ref_id" ON "cfbd"."team_punting_season" ("returning_ref_id");
CREATE INDEX "ix_team_punting_game_punting_ref_id" ON "cfbd"."team_punting_game" ("punting_ref_id");
CREATE INDEX "ix_team_punting_game_returning_ref_id" ON "cfbd"."team_punting_game" ("returning_ref_id");
CREATE INDEX "ix_play_clock_parent_row_id" ON "cfbd"."play_clock" ("parent_row_id");
CREATE INDEX "ix_play_stat_clock_parent_row_id" ON "cfbd"."play_stat_clock" ("parent_row_id");
CREATE INDEX "ix_playoff_participant_team_ref_id" ON "cfbd"."playoff_participant" ("team_ref_id");
CREATE INDEX "ix_playoff_matchup_slot_participant_ref_id" ON "cfbd"."playoff_matchup_slot" ("participant_ref_id");
CREATE INDEX "ix_playoff_matchup_slot_source_ref_id" ON "cfbd"."playoff_matchup_slot" ("source_ref_id");
CREATE INDEX "ix_playoff_linked_game_home_team_ref_id" ON "cfbd"."playoff_linked_game" ("home_team_ref_id");
CREATE INDEX "ix_playoff_linked_game_away_team_ref_id" ON "cfbd"."playoff_linked_game" ("away_team_ref_id");
CREATE INDEX "ix_playoff_matchup_game_ref_id" ON "cfbd"."playoff_matchup" ("game_ref_id");
CREATE INDEX "ix_playoff_matchup_advances_to_ref_id" ON "cfbd"."playoff_matchup" ("advances_to_ref_id");
CREATE INDEX "ix_cfp_playoff_champion_ref_id" ON "cfbd"."cfp_playoff" ("champion_ref_id");
CREATE INDEX "ix_player_usage_usage_parent_row_id" ON "cfbd"."player_usage_usage" ("parent_row_id");
CREATE INDEX "ix_player_season_overview_ppa_average_parent_row_id" ON "cfbd"."player_season_overview_ppa_average" ("parent_row_id");
CREATE INDEX "ix_player_season_overview_ppa_total_parent_row_id" ON "cfbd"."player_season_overview_ppa_total" ("parent_row_id");
CREATE INDEX "ix_player_season_overview_ppa_ref_id" ON "cfbd"."player_season_overview" ("ppa_ref_id");
CREATE INDEX "ix_player_season_overview_box_score_stats_parent_row_id" ON "cfbd"."player_season_overview_box_score_stats" ("parent_row_id");
CREATE INDEX "ix_player_season_overview_usage_parent_row_id" ON "cfbd"."player_season_overview_usage" ("parent_row_id");
CREATE INDEX "ix_passing_play_clock_ref_id" ON "cfbd"."passing_play" ("clock_ref_id");
CREATE INDEX "ix_player_passing_season_locations_ref_id" ON "cfbd"."player_passing_season" ("locations_ref_id");
CREATE INDEX "ix_player_passing_game_locations_ref_id" ON "cfbd"."player_passing_game" ("locations_ref_id");
CREATE INDEX "ix_team_passing_game_offense_ref_id" ON "cfbd"."team_passing_game" ("offense_ref_id");
CREATE INDEX "ix_team_passing_game_defense_ref_id" ON "cfbd"."team_passing_game" ("defense_ref_id");
CREATE INDEX "ix_team_season_predicted_points_added_offense_parent_row_id" ON "cfbd"."team_season_predicted_points_added_offense" ("parent_row_id");
CREATE INDEX "ix_team_season_predicted_points_added_offense_cumulati_dfc25632" ON "cfbd"."team_season_predicted_points_added_offense_cumulative" ("parent_row_id");
CREATE INDEX "ix_team_season_predicted_points_added_defense_parent_row_id" ON "cfbd"."team_season_predicted_points_added_defense" ("parent_row_id");
CREATE INDEX "ix_team_season_predicted_points_added_defense_cumulati_db616d99" ON "cfbd"."team_season_predicted_points_added_defense_cumulative" ("parent_row_id");
CREATE INDEX "ix_team_game_predicted_points_added_offense_parent_row_id" ON "cfbd"."team_game_predicted_points_added_offense" ("parent_row_id");
CREATE INDEX "ix_team_game_predicted_points_added_defense_parent_row_id" ON "cfbd"."team_game_predicted_points_added_defense" ("parent_row_id");
CREATE INDEX "ix_player_game_predicted_points_added_average_ppa_parent_row_id" ON "cfbd"."player_game_predicted_points_added_average_ppa" ("parent_row_id");
CREATE INDEX "ix_player_season_predicted_points_added_average_ppa_pa_671b5179" ON "cfbd"."player_season_predicted_points_added_average_ppa" ("parent_row_id");
CREATE INDEX "ix_player_season_predicted_points_added_total_ppa_parent_row_id" ON "cfbd"."player_season_predicted_points_added_total_ppa" ("parent_row_id");
CREATE INDEX "ix_live_game_team_line_scores_parent_row_id" ON "cfbd"."live_game_team_line_scores" ("parent_row_id");
CREATE INDEX "ix_user_info_features_ref_id" ON "cfbd"."user_info" ("features_ref_id");
CREATE INDEX "ix_user_info_products_parent_row_id" ON "cfbd"."user_info_products" ("parent_row_id");
CREATE INDEX "ix_user_usage_window_ref_id" ON "cfbd"."user_usage" ("window_ref_id");
CREATE INDEX "ix_user_usage_totals_ref_id" ON "cfbd"."user_usage" ("totals_ref_id");
CREATE INDEX "ix_game_playoff_ref_id" ON "cfbd"."game" ("playoff_ref_id");
CREATE INDEX "ix_game_home_line_scores_parent_row_id" ON "cfbd"."game_home_line_scores" ("parent_row_id");
CREATE INDEX "ix_game_away_line_scores_parent_row_id" ON "cfbd"."game_away_line_scores" ("parent_row_id");
CREATE INDEX "ix_preview_section_selected_odds_data_ref_id" ON "cfbd"."preview_section_selected_odds" ("data_ref_id");
CREATE INDEX "ix_schedule_game_venue_ref_id" ON "cfbd"."schedule_game" ("venue_ref_id");
CREATE INDEX "ix_schedule_game_home_team_ref_id" ON "cfbd"."schedule_game" ("home_team_ref_id");
CREATE INDEX "ix_schedule_game_away_team_ref_id" ON "cfbd"."schedule_game" ("away_team_ref_id");
CREATE INDEX "ix_schedule_game_playoff_ref_id" ON "cfbd"."schedule_game" ("playoff_ref_id");
CREATE INDEX "ix_schedule_game_broadcasts_ref_id" ON "cfbd"."schedule_game" ("broadcasts_ref_id");
CREATE INDEX "ix_schedule_game_odds_ref_id" ON "cfbd"."schedule_game" ("odds_ref_id");
CREATE INDEX "ix_game_schedule_window_ref_id" ON "cfbd"."game_schedule" ("window_ref_id");
CREATE INDEX "ix_game_schedule_following_window_ref_id" ON "cfbd"."game_schedule" ("following_window_ref_id");
CREATE INDEX "ix_game_schedule_filters_parent_row_id" ON "cfbd"."game_schedule_filters" ("parent_row_id");
CREATE INDEX "ix_game_preview_metadata_venue_ref_id" ON "cfbd"."game_preview_metadata" ("venue_ref_id");
CREATE INDEX "ix_game_preview_metadata_home_team_ref_id" ON "cfbd"."game_preview_metadata" ("home_team_ref_id");
CREATE INDEX "ix_game_preview_metadata_away_team_ref_id" ON "cfbd"."game_preview_metadata" ("away_team_ref_id");
CREATE INDEX "ix_game_preview_metadata_playoff_ref_id" ON "cfbd"."game_preview_metadata" ("playoff_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_record_data_410db922" ON "cfbd"."preview_section_team_season_overview_at_record_data" ("parent_row_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_6bcf3ab5" ON "cfbd"."preview_section_team_season_overview_at_ratings_data" ("parent_row_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_997f3dcf" ON "cfbd"."preview_section_team_season_overview_at_ratings_data" ("srs_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_503c4008" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_sp" ("parent_row_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_1f9a7ca6" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_sp" ("special_teams_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_55f929e8" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_sp" ("defense_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_d2ff8d09" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_sp" ("offense_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_9d54c14f" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_sp" ("overall_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_a8223f96" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_core" ("parent_row_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_493cfaec" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_core" ("defense_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_66e6539e" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_core" ("offense_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_ce7c1b64" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_core" ("overall_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_ef10ce39" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi" ("parent_row_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_12b598f0" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi" ("special_teams_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_5899c786" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi" ("defense_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_54be12e9" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi" ("offense_ref_id");
CREATE INDEX "ix_preview_section_team_season_overview_at_ratings_dat_68ba33ac" ON "cfbd"."preview_section_team_season_overview_at_ratings_data_fpi" ("overall_ref_id");
CREATE INDEX "ix_preview_team_statistics_stat_rankings_ref_id" ON "cfbd"."preview_team_statistics" ("stat_rankings_ref_id");
CREATE INDEX "ix_preview_team_statistics_advanced_ref_id" ON "cfbd"."preview_team_statistics" ("advanced_ref_id");
CREATE INDEX "ix_preview_team_statistics_passing_ref_id" ON "cfbd"."preview_team_statistics" ("passing_ref_id");
CREATE INDEX "ix_preview_team_statistics_rushing_ref_id" ON "cfbd"."preview_team_statistics" ("rushing_ref_id");
CREATE INDEX "ix_preview_section_preview_team_statistics_data_ref_id" ON "cfbd"."preview_section_preview_team_statistics" ("data_ref_id");
CREATE INDEX "ix_preview_key_players_ppa_ref_id" ON "cfbd"."preview_key_players" ("ppa_ref_id");
CREATE INDEX "ix_preview_key_players_usage_ref_id" ON "cfbd"."preview_key_players" ("usage_ref_id");
CREATE INDEX "ix_preview_key_players_passing_ref_id" ON "cfbd"."preview_key_players" ("passing_ref_id");
CREATE INDEX "ix_preview_key_players_rushing_ref_id" ON "cfbd"."preview_key_players" ("rushing_ref_id");
CREATE INDEX "ix_preview_key_players_receiving_ref_id" ON "cfbd"."preview_key_players" ("receiving_ref_id");
CREATE INDEX "ix_recent_result_venue_ref_id" ON "cfbd"."recent_result" ("venue_ref_id");
CREATE INDEX "ix_recent_result_opponent_parent_row_id" ON "cfbd"."recent_result_opponent" ("parent_row_id");
CREATE INDEX "ix_free_preview_team_record_ref_id" ON "cfbd"."free_preview_team" ("record_ref_id");
CREATE INDEX "ix_free_preview_team_ratings_ref_id" ON "cfbd"."free_preview_team" ("ratings_ref_id");
CREATE INDEX "ix_free_preview_team_statistics_ref_id" ON "cfbd"."free_preview_team" ("statistics_ref_id");
CREATE INDEX "ix_free_preview_team_key_players_ref_id" ON "cfbd"."free_preview_team" ("key_players_ref_id");
CREATE INDEX "ix_free_preview_team_recent_results_ref_id" ON "cfbd"."free_preview_team" ("recent_results_ref_id");
CREATE INDEX "ix_series_meeting_venue_ref_id" ON "cfbd"."series_meeting" ("venue_ref_id");
CREATE INDEX "ix_series_history_latest_meeting_ref_id" ON "cfbd"."series_history" ("latest_meeting_ref_id");
CREATE INDEX "ix_series_history_streak_parent_row_id" ON "cfbd"."series_history_streak" ("parent_row_id");
CREATE INDEX "ix_preview_section_series_history_data_ref_id" ON "cfbd"."preview_section_series_history" ("data_ref_id");
CREATE INDEX "ix_free_preview_analysis_broadcasts_ref_id" ON "cfbd"."free_preview_analysis" ("broadcasts_ref_id");
CREATE INDEX "ix_free_preview_analysis_odds_ref_id" ON "cfbd"."free_preview_analysis" ("odds_ref_id");
CREATE INDEX "ix_free_preview_analysis_home_ref_id" ON "cfbd"."free_preview_analysis" ("home_ref_id");
CREATE INDEX "ix_free_preview_analysis_away_ref_id" ON "cfbd"."free_preview_analysis" ("away_ref_id");
CREATE INDEX "ix_free_preview_analysis_series_ref_id" ON "cfbd"."free_preview_analysis" ("series_ref_id");
CREATE INDEX "ix_game_preview_game_ref_id" ON "cfbd"."game_preview" ("game_ref_id");
CREATE INDEX "ix_game_preview_analysis_ref_id" ON "cfbd"."game_preview" ("analysis_ref_id");
CREATE INDEX "ix_preview_adjusted_team_metrics_metrics_ref_id" ON "cfbd"."preview_adjusted_team_metrics" ("metrics_ref_id");
CREATE INDEX "ix_preview_section_preview_adjusted_team_metrics_data_ref_id" ON "cfbd"."preview_section_preview_adjusted_team_metrics" ("data_ref_id");
CREATE INDEX "ix_adjusted_preview_team_team_metrics_ref_id" ON "cfbd"."adjusted_preview_team" ("team_metrics_ref_id");
CREATE INDEX "ix_adjusted_preview_team_passing_ref_id" ON "cfbd"."adjusted_preview_team" ("passing_ref_id");
CREATE INDEX "ix_adjusted_preview_team_rushing_ref_id" ON "cfbd"."adjusted_preview_team" ("rushing_ref_id");
CREATE INDEX "ix_adjusted_preview_team_kicking_ref_id" ON "cfbd"."adjusted_preview_team" ("kicking_ref_id");
CREATE INDEX "ix_adjusted_preview_analysis_home_ref_id" ON "cfbd"."adjusted_preview_analysis" ("home_ref_id");
CREATE INDEX "ix_adjusted_preview_analysis_away_ref_id" ON "cfbd"."adjusted_preview_analysis" ("away_ref_id");
CREATE INDEX "ix_adjusted_game_preview_game_ref_id" ON "cfbd"."adjusted_game_preview" ("game_ref_id");
CREATE INDEX "ix_adjusted_game_preview_analysis_ref_id" ON "cfbd"."adjusted_game_preview" ("analysis_ref_id");
CREATE INDEX "ix_team_records_total_ref_id" ON "cfbd"."team_records" ("total_ref_id");
CREATE INDEX "ix_team_records_conference_games_ref_id" ON "cfbd"."team_records" ("conference_games_ref_id");
CREATE INDEX "ix_team_records_home_games_ref_id" ON "cfbd"."team_records" ("home_games_ref_id");
CREATE INDEX "ix_team_records_away_games_ref_id" ON "cfbd"."team_records" ("away_games_ref_id");
CREATE INDEX "ix_team_records_neutral_site_games_ref_id" ON "cfbd"."team_records" ("neutral_site_games_ref_id");
CREATE INDEX "ix_team_records_regular_season_ref_id" ON "cfbd"."team_records" ("regular_season_ref_id");
CREATE INDEX "ix_team_records_postseason_ref_id" ON "cfbd"."team_records" ("postseason_ref_id");
CREATE INDEX "ix_scoreboard_game_venue_parent_row_id" ON "cfbd"."scoreboard_game_venue" ("parent_row_id");
CREATE INDEX "ix_scoreboard_game_home_team_parent_row_id" ON "cfbd"."scoreboard_game_home_team" ("parent_row_id");
CREATE INDEX "ix_scoreboard_game_home_team_line_scores_parent_row_id" ON "cfbd"."scoreboard_game_home_team_line_scores" ("parent_row_id");
CREATE INDEX "ix_scoreboard_game_away_team_parent_row_id" ON "cfbd"."scoreboard_game_away_team" ("parent_row_id");
CREATE INDEX "ix_scoreboard_game_away_team_line_scores_parent_row_id" ON "cfbd"."scoreboard_game_away_team_line_scores" ("parent_row_id");
CREATE INDEX "ix_scoreboard_game_weather_parent_row_id" ON "cfbd"."scoreboard_game_weather" ("parent_row_id");
CREATE INDEX "ix_scoreboard_game_betting_parent_row_id" ON "cfbd"."scoreboard_game_betting" ("parent_row_id");
CREATE INDEX "ix_drive_start_time_parent_row_id" ON "cfbd"."drive_start_time" ("parent_row_id");
CREATE INDEX "ix_drive_end_time_parent_row_id" ON "cfbd"."drive_end_time" ("parent_row_id");
CREATE INDEX "ix_drive_elapsed_parent_row_id" ON "cfbd"."drive_elapsed" ("parent_row_id");
CREATE INDEX "ix_draft_pick_hometown_info_parent_row_id" ON "cfbd"."draft_pick_hometown_info" ("parent_row_id");
CREATE INDEX "ix_coach_profile_current_team_ref_id" ON "cfbd"."coach_profile" ("current_team_ref_id");
CREATE INDEX "ix_coach_profile_career_ref_id" ON "cfbd"."coach_profile" ("career_ref_id");
CREATE INDEX "ix_coach_profile_alma_mater_ref_id" ON "cfbd"."coach_profile" ("alma_mater_ref_id");
CREATE INDEX "ix_coach_rating_context_year_over_year_parent_row_id" ON "cfbd"."coach_rating_context_year_over_year" ("parent_row_id");
CREATE INDEX "ix_coach_record_splits_conference_ref_id" ON "cfbd"."coach_record_splits" ("conference_ref_id");
CREATE INDEX "ix_coach_record_splits_postseason_ref_id" ON "cfbd"."coach_record_splits" ("postseason_ref_id");
CREATE INDEX "ix_coach_record_splits_home_ref_id" ON "cfbd"."coach_record_splits" ("home_ref_id");
CREATE INDEX "ix_coach_record_splits_away_ref_id" ON "cfbd"."coach_record_splits" ("away_ref_id");
CREATE INDEX "ix_coach_record_splits_neutral_ref_id" ON "cfbd"."coach_record_splits" ("neutral_ref_id");
CREATE INDEX "ix_detailed_coach_season_coach_ref_id" ON "cfbd"."detailed_coach_season" ("coach_ref_id");
CREATE INDEX "ix_detailed_coach_season_team_ref_id" ON "cfbd"."detailed_coach_season" ("team_ref_id");
CREATE INDEX "ix_detailed_coach_season_team_metrics_ref_id" ON "cfbd"."detailed_coach_season" ("team_metrics_ref_id");
CREATE INDEX "ix_detailed_coach_season_recruiting_ref_id" ON "cfbd"."detailed_coach_season" ("recruiting_ref_id");
CREATE INDEX "ix_detailed_coach_season_poll_resume_ref_id" ON "cfbd"."detailed_coach_season" ("poll_resume_ref_id");
CREATE INDEX "ix_detailed_coach_season_record_splits_ref_id" ON "cfbd"."detailed_coach_season" ("record_splits_ref_id");
CREATE INDEX "ix_detailed_coach_season_scoring_ref_id" ON "cfbd"."detailed_coach_season" ("scoring_ref_id");
CREATE INDEX "ix_detailed_coach_season_cfp_ref_id" ON "cfbd"."detailed_coach_season" ("cfp_ref_id");
CREATE INDEX "ix_detailed_coach_season_draft_following_season_ref_id" ON "cfbd"."detailed_coach_season" ("draft_following_season_ref_id");
CREATE INDEX "ix_coach_tenure_coach_ref_id" ON "cfbd"."coach_tenure" ("coach_ref_id");
CREATE INDEX "ix_coach_tenure_team_ref_id" ON "cfbd"."coach_tenure" ("team_ref_id");
CREATE INDEX "ix_coach_tenure_record_ref_id" ON "cfbd"."coach_tenure" ("record_ref_id");
CREATE INDEX "ix_team_ppa_overall_ref_id" ON "cfbd"."team_ppa" ("overall_ref_id");
CREATE INDEX "ix_team_ppa_passing_ref_id" ON "cfbd"."team_ppa" ("passing_ref_id");
CREATE INDEX "ix_team_ppa_rushing_ref_id" ON "cfbd"."team_ppa" ("rushing_ref_id");
CREATE INDEX "ix_team_success_rates_overall_ref_id" ON "cfbd"."team_success_rates" ("overall_ref_id");
CREATE INDEX "ix_team_success_rates_standard_downs_ref_id" ON "cfbd"."team_success_rates" ("standard_downs_ref_id");
CREATE INDEX "ix_team_success_rates_passing_downs_ref_id" ON "cfbd"."team_success_rates" ("passing_downs_ref_id");
CREATE INDEX "ix_team_explosiveness_overall_ref_id" ON "cfbd"."team_explosiveness" ("overall_ref_id");
CREATE INDEX "ix_player_ppa_average_ref_id" ON "cfbd"."player_ppa" ("average_ref_id");
CREATE INDEX "ix_player_ppa_cumulative_ref_id" ON "cfbd"."player_ppa" ("cumulative_ref_id");
CREATE INDEX "ix_advanced_box_score_game_info_parent_row_id" ON "cfbd"."advanced_box_score_game_info" ("parent_row_id");
CREATE INDEX "ix_advanced_box_score_teams_parent_row_id" ON "cfbd"."advanced_box_score_teams" ("parent_row_id");
CREATE INDEX "ix_advanced_box_score_players_parent_row_id" ON "cfbd"."advanced_box_score_players" ("parent_row_id");
CREATE INDEX "ix_link_team_season_overview_players_usage_parent_row_id" ON "cfbd"."link_team_season_overview_players_usage" ("parent_row_id");
CREATE INDEX "ix_link_team_season_overview_players_usage_target_row_id" ON "cfbd"."link_team_season_overview_players_usage" ("target_row_id");
CREATE INDEX "ix_link_team_season_overview_players_ppa_parent_row_id" ON "cfbd"."link_team_season_overview_players_ppa" ("parent_row_id");
CREATE INDEX "ix_link_team_season_overview_players_ppa_target_row_id" ON "cfbd"."link_team_season_overview_players_ppa" ("target_row_id");
CREATE INDEX "ix_link_matchup_games_parent_row_id" ON "cfbd"."link_matchup_games" ("parent_row_id");
CREATE INDEX "ix_link_matchup_games_target_row_id" ON "cfbd"."link_matchup_games" ("target_row_id");
CREATE INDEX "ix_link_poll_ranks_parent_row_id" ON "cfbd"."link_poll_ranks" ("parent_row_id");
CREATE INDEX "ix_link_poll_ranks_target_row_id" ON "cfbd"."link_poll_ranks" ("target_row_id");
CREATE INDEX "ix_link_poll_week_polls_parent_row_id" ON "cfbd"."link_poll_week_polls" ("parent_row_id");
CREATE INDEX "ix_link_poll_week_polls_target_row_id" ON "cfbd"."link_poll_week_polls" ("target_row_id");
CREATE INDEX "ix_link_playoff_matchup_slots_parent_row_id" ON "cfbd"."link_playoff_matchup_slots" ("parent_row_id");
CREATE INDEX "ix_link_playoff_matchup_slots_target_row_id" ON "cfbd"."link_playoff_matchup_slots" ("target_row_id");
CREATE INDEX "ix_link_playoff_round_record_matchups_parent_row_id" ON "cfbd"."link_playoff_round_record_matchups" ("parent_row_id");
CREATE INDEX "ix_link_playoff_round_record_matchups_target_row_id" ON "cfbd"."link_playoff_round_record_matchups" ("target_row_id");
CREATE INDEX "ix_link_cfp_playoff_participants_parent_row_id" ON "cfbd"."link_cfp_playoff_participants" ("parent_row_id");
CREATE INDEX "ix_link_cfp_playoff_participants_target_row_id" ON "cfbd"."link_cfp_playoff_participants" ("target_row_id");
CREATE INDEX "ix_link_cfp_playoff_rounds_parent_row_id" ON "cfbd"."link_cfp_playoff_rounds" ("parent_row_id");
CREATE INDEX "ix_link_cfp_playoff_rounds_target_row_id" ON "cfbd"."link_cfp_playoff_rounds" ("target_row_id");
CREATE INDEX "ix_link_player_search_result_team_stints_parent_row_id" ON "cfbd"."link_player_search_result_team_stints" ("parent_row_id");
CREATE INDEX "ix_link_player_search_result_team_stints_target_row_id" ON "cfbd"."link_player_search_result_team_stints" ("target_row_id");
CREATE INDEX "ix_link_player_season_overview_category_stats_parent_row_id" ON "cfbd"."link_player_season_overview_category_stats" ("parent_row_id");
CREATE INDEX "ix_link_player_season_overview_category_stats_target_row_id" ON "cfbd"."link_player_season_overview_category_stats" ("target_row_id");
CREATE INDEX "ix_link_player_season_overview_box_score_stats_categor_597e9c32" ON "cfbd"."link_player_season_overview_box_score_stats_categories" ("parent_row_id");
CREATE INDEX "ix_link_player_season_overview_box_score_stats_categor_f5d6989b" ON "cfbd"."link_player_season_overview_box_score_stats_categories" ("target_row_id");
CREATE INDEX "ix_link_live_game_drive_plays_parent_row_id" ON "cfbd"."link_live_game_drive_plays" ("parent_row_id");
CREATE INDEX "ix_link_live_game_drive_plays_target_row_id" ON "cfbd"."link_live_game_drive_plays" ("target_row_id");
CREATE INDEX "ix_link_live_game_teams_parent_row_id" ON "cfbd"."link_live_game_teams" ("parent_row_id");
CREATE INDEX "ix_link_live_game_teams_target_row_id" ON "cfbd"."link_live_game_teams" ("target_row_id");
CREATE INDEX "ix_link_live_game_drives_parent_row_id" ON "cfbd"."link_live_game_drives" ("parent_row_id");
CREATE INDEX "ix_link_live_game_drives_target_row_id" ON "cfbd"."link_live_game_drives" ("target_row_id");
CREATE INDEX "ix_link_betting_game_lines_parent_row_id" ON "cfbd"."link_betting_game_lines" ("parent_row_id");
CREATE INDEX "ix_link_betting_game_lines_target_row_id" ON "cfbd"."link_betting_game_lines" ("target_row_id");
CREATE INDEX "ix_link_user_usage_top_endpoints_parent_row_id" ON "cfbd"."link_user_usage_top_endpoints" ("parent_row_id");
CREATE INDEX "ix_link_user_usage_top_endpoints_target_row_id" ON "cfbd"."link_user_usage_top_endpoints" ("target_row_id");
CREATE INDEX "ix_link_user_usage_recent_requests_parent_row_id" ON "cfbd"."link_user_usage_recent_requests" ("parent_row_id");
CREATE INDEX "ix_link_user_usage_recent_requests_target_row_id" ON "cfbd"."link_user_usage_recent_requests" ("target_row_id");
CREATE INDEX "ix_link_game_team_stats_team_stats_parent_row_id" ON "cfbd"."link_game_team_stats_team_stats" ("parent_row_id");
CREATE INDEX "ix_link_game_team_stats_team_stats_target_row_id" ON "cfbd"."link_game_team_stats_team_stats" ("target_row_id");
CREATE INDEX "ix_link_game_team_stats_teams_parent_row_id" ON "cfbd"."link_game_team_stats_teams" ("parent_row_id");
CREATE INDEX "ix_link_game_team_stats_teams_target_row_id" ON "cfbd"."link_game_team_stats_teams" ("target_row_id");
CREATE INDEX "ix_link_game_player_stat_types_athletes_parent_row_id" ON "cfbd"."link_game_player_stat_types_athletes" ("parent_row_id");
CREATE INDEX "ix_link_game_player_stat_types_athletes_target_row_id" ON "cfbd"."link_game_player_stat_types_athletes" ("target_row_id");
CREATE INDEX "ix_link_game_player_stat_categories_types_parent_row_id" ON "cfbd"."link_game_player_stat_categories_types" ("parent_row_id");
CREATE INDEX "ix_link_game_player_stat_categories_types_target_row_id" ON "cfbd"."link_game_player_stat_categories_types" ("target_row_id");
CREATE INDEX "ix_link_game_player_stats_team_categories_parent_row_id" ON "cfbd"."link_game_player_stats_team_categories" ("parent_row_id");
CREATE INDEX "ix_link_game_player_stats_team_categories_target_row_id" ON "cfbd"."link_game_player_stats_team_categories" ("target_row_id");
CREATE INDEX "ix_link_game_player_stats_teams_parent_row_id" ON "cfbd"."link_game_player_stats_teams" ("parent_row_id");
CREATE INDEX "ix_link_game_player_stats_teams_target_row_id" ON "cfbd"."link_game_player_stats_teams" ("target_row_id");
CREATE INDEX "ix_link_preview_section_preview_broadcast_array_data_p_bb3840cb" ON "cfbd"."link_preview_section_preview_broadcast_array_data" ("parent_row_id");
CREATE INDEX "ix_link_preview_section_preview_broadcast_array_data_t_983e83b2" ON "cfbd"."link_preview_section_preview_broadcast_array_data" ("target_row_id");
CREATE INDEX "ix_link_game_schedule_games_parent_row_id" ON "cfbd"."link_game_schedule_games" ("parent_row_id");
CREATE INDEX "ix_link_game_schedule_games_target_row_id" ON "cfbd"."link_game_schedule_games" ("target_row_id");
CREATE INDEX "ix_link_preview_section_preview_key_player_array_data__4166c6ab" ON "cfbd"."link_preview_section_preview_key_player_array_data" ("parent_row_id");
CREATE INDEX "ix_link_preview_section_preview_key_player_array_data__99543738" ON "cfbd"."link_preview_section_preview_key_player_array_data" ("target_row_id");
CREATE INDEX "ix_link_preview_section_recent_result_array_data_parent_row_id" ON "cfbd"."link_preview_section_recent_result_array_data" ("parent_row_id");
CREATE INDEX "ix_link_preview_section_recent_result_array_data_target_row_id" ON "cfbd"."link_preview_section_recent_result_array_data" ("target_row_id");
CREATE INDEX "ix_link_series_history_recent_meetings_parent_row_id" ON "cfbd"."link_series_history_recent_meetings" ("parent_row_id");
CREATE INDEX "ix_link_series_history_recent_meetings_target_row_id" ON "cfbd"."link_series_history_recent_meetings" ("target_row_id");
CREATE INDEX "ix_link_preview_section_preview_player_wepa_array_data_959d26fa" ON "cfbd"."link_preview_section_preview_player_wepa_array_data" ("parent_row_id");
CREATE INDEX "ix_link_preview_section_preview_player_wepa_array_data_92812873" ON "cfbd"."link_preview_section_preview_player_wepa_array_data" ("target_row_id");
CREATE INDEX "ix_link_preview_section_preview_kicker_paar_array_data_202e9aab" ON "cfbd"."link_preview_section_preview_kicker_paar_array_data" ("parent_row_id");
CREATE INDEX "ix_link_preview_section_preview_kicker_paar_array_data_4261b360" ON "cfbd"."link_preview_section_preview_kicker_paar_array_data" ("target_row_id");
CREATE INDEX "ix_link_coach_seasons_parent_row_id" ON "cfbd"."link_coach_seasons" ("parent_row_id");
CREATE INDEX "ix_link_coach_seasons_target_row_id" ON "cfbd"."link_coach_seasons" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_rushing_advanced_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_rushing_advanced" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_rushing_advanced_target_row_id" ON "cfbd"."link_advanced_box_score_teams_rushing_advanced" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_passing_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_passing" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_passing_target_row_id" ON "cfbd"."link_advanced_box_score_teams_passing" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_field_position_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_field_position" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_field_position_target_row_id" ON "cfbd"."link_advanced_box_score_teams_field_position" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_scoring_opportunities_db1b6683" ON "cfbd"."link_advanced_box_score_teams_scoring_opportunities" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_scoring_opportunities_1d30074e" ON "cfbd"."link_advanced_box_score_teams_scoring_opportunities" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_havoc_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_havoc" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_havoc_target_row_id" ON "cfbd"."link_advanced_box_score_teams_havoc" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_rushing_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_rushing" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_rushing_target_row_id" ON "cfbd"."link_advanced_box_score_teams_rushing" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_explosiveness_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_explosiveness" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_explosiveness_target_row_id" ON "cfbd"."link_advanced_box_score_teams_explosiveness" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_success_rates_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_success_rates" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_success_rates_target_row_id" ON "cfbd"."link_advanced_box_score_teams_success_rates" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_cumulative_ppa_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_cumulative_ppa" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_cumulative_ppa_target_row_id" ON "cfbd"."link_advanced_box_score_teams_cumulative_ppa" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_ppa_parent_row_id" ON "cfbd"."link_advanced_box_score_teams_ppa" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_teams_ppa_target_row_id" ON "cfbd"."link_advanced_box_score_teams_ppa" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_ppa_parent_row_id" ON "cfbd"."link_advanced_box_score_players_ppa" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_ppa_target_row_id" ON "cfbd"."link_advanced_box_score_players_ppa" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_usage_parent_row_id" ON "cfbd"."link_advanced_box_score_players_usage" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_usage_target_row_id" ON "cfbd"."link_advanced_box_score_players_usage" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_rushing_parent_row_id" ON "cfbd"."link_advanced_box_score_players_rushing" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_rushing_target_row_id" ON "cfbd"."link_advanced_box_score_players_rushing" ("target_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_passing_parent_row_id" ON "cfbd"."link_advanced_box_score_players_passing" ("parent_row_id");
CREATE INDEX "ix_link_advanced_box_score_players_passing_target_row_id" ON "cfbd"."link_advanced_box_score_players_passing" ("target_row_id");
CREATE INDEX "ix_player_weighted_epa_athlete_id" ON "cfbd"."player_weighted_epa" ("athlete_id");
CREATE INDEX "ix_kicker_paar_athlete_id" ON "cfbd"."kicker_paar" ("athlete_id");
CREATE INDEX "ix_player_stat_player_id" ON "cfbd"."player_stat" ("player_id");
CREATE INDEX "ix_rushing_play_rusher_id" ON "cfbd"."rushing_play" ("rusher_id");
CREATE INDEX "ix_player_rushing_season_player_id" ON "cfbd"."player_rushing_season" ("player_id");
CREATE INDEX "ix_player_rushing_game_player_id" ON "cfbd"."player_rushing_game" ("player_id");
CREATE INDEX "ix_recruit_athlete_id" ON "cfbd"."recruit" ("athlete_id");
CREATE INDEX "ix_punting_play_punter_id" ON "cfbd"."punting_play" ("punter_id");
CREATE INDEX "ix_punting_play_receiver_id" ON "cfbd"."punting_play" ("receiver_id");
CREATE INDEX "ix_punting_play_returner_id" ON "cfbd"."punting_play" ("returner_id");
CREATE INDEX "ix_punting_play_blocker_id" ON "cfbd"."punting_play" ("blocker_id");
CREATE INDEX "ix_player_punting_season_player_id" ON "cfbd"."player_punting_season" ("player_id");
CREATE INDEX "ix_player_punting_game_player_id" ON "cfbd"."player_punting_game" ("player_id");
CREATE INDEX "ix_play_stat_athlete_id" ON "cfbd"."play_stat" ("athlete_id");
CREATE INDEX "ix_passing_play_passer_id" ON "cfbd"."passing_play" ("passer_id");
CREATE INDEX "ix_passing_play_target_id" ON "cfbd"."passing_play" ("target_id");
CREATE INDEX "ix_player_passing_season_player_id" ON "cfbd"."player_passing_season" ("player_id");
CREATE INDEX "ix_player_passing_game_player_id" ON "cfbd"."player_passing_game" ("player_id");
CREATE INDEX "ix_selected_odds_provider_id" ON "cfbd"."selected_odds" ("provider_id");
CREATE INDEX "ix_preview_key_player_athlete_id" ON "cfbd"."preview_key_player" ("athlete_id");
CREATE INDEX "ix_pick_player_weighted_epa_exclude_keyof_player_weigh_be6d40ef" ON "cfbd"."pick_player_weighted_epa_exclude_keyof_player_weighted_epa_plays" ("athlete_id");
CREATE INDEX "ix_preview_player_wepa_athlete_id" ON "cfbd"."preview_player_wepa" ("athlete_id");
CREATE INDEX "ix_pick_kicker_paar_exclude_keyof_kicker_paar_attempts_cddce2d5" ON "cfbd"."pick_kicker_paar_exclude_keyof_kicker_paar_attempts" ("athlete_id");
CREATE INDEX "ix_preview_kicker_paar_athlete_id" ON "cfbd"."preview_kicker_paar" ("athlete_id");
CREATE INDEX "ix_draft_pick_nfl_team_id" ON "cfbd"."draft_pick" ("nfl_team_id");
CREATE INDEX "ix_coach_profile_wikidata_id" ON "cfbd"."coach_profile" ("wikidata_id");
CREATE INDEX "ix_team_season_player_ppa_id" ON "cfbd"."team_season_player_ppa" ("id");
CREATE INDEX "ix_team_season_player_usage_id" ON "cfbd"."team_season_player_usage" ("id");
CREATE INDEX "ix_roster_player_id" ON "cfbd"."roster_player" ("id");
CREATE INDEX "ix_player_season_success_rate_id" ON "cfbd"."player_season_success_rate" ("id");
CREATE INDEX "ix_player_game_success_rate_id" ON "cfbd"."player_game_success_rate" ("id");
CREATE INDEX "ix_player_search_result_id" ON "cfbd"."player_search_result" ("id");
CREATE INDEX "ix_player_usage_id" ON "cfbd"."player_usage" ("id");
CREATE INDEX "ix_player_season_overview_id" ON "cfbd"."player_season_overview" ("id");
CREATE INDEX "ix_player_game_predicted_points_added_id" ON "cfbd"."player_game_predicted_points_added" ("id");
CREATE INDEX "ix_player_season_predicted_points_added_id" ON "cfbd"."player_season_predicted_points_added" ("id");
CREATE INDEX "ix_game_player_stat_player_id" ON "cfbd"."game_player_stat_player" ("id");

-- Review items retained from the logical model and DDL generation.
-- FK candidate adjusted_team_metrics.team_id -> team omitted: target has no enforced unique key.
-- FK candidate team_season_stat_rankings.team_id -> team omitted: target has no enforced unique key.
-- FK candidate team_season_overview.team_id -> team omitted: target has no enforced unique key.
-- FK candidate team_ats.team_id -> team omitted: target has no enforced unique key.
-- FK candidate team_conference_change.team_id -> team omitted: target has no enforced unique key.
-- FK candidate team_conference_change.from_conference_id -> conference omitted: target has no enforced unique key.
-- FK candidate team_conference_change.to_conference_id -> conference omitted: target has no enforced unique key.
-- FK candidate team_conference_affiliation.team_id -> team omitted: target has no enforced unique key.
-- FK candidate team_conference_affiliation.conference_id -> conference omitted: target has no enforced unique key.
-- FK candidate player_game_success_rate.game_id -> game omitted: target has no enforced unique key.
-- FK candidate advanced_game_stat.game_id -> game omitted: target has no enforced unique key.
-- FK candidate game_havoc_stats.game_id -> game omitted: target has no enforced unique key.
-- FK candidate rushing_play.game_id -> game omitted: target has no enforced unique key.
-- FK candidate rushing_play.play_id -> play omitted: target has no enforced unique key.
-- FK candidate rushing_play.drive_id -> drive omitted: target has no enforced unique key.
-- FK candidate rushing_play.offense_id -> team omitted: target has no enforced unique key.
-- FK candidate rushing_play.defense_id -> team omitted: target has no enforced unique key.
-- FK candidate player_rushing_game.game_id -> game omitted: target has no enforced unique key.
-- FK candidate team_rushing_game.game_id -> game omitted: target has no enforced unique key.
-- FK candidate poll_rank.team_id -> team omitted: target has no enforced unique key.
-- FK candidate punting_play.game_id -> game omitted: target has no enforced unique key.
-- FK candidate punting_play.play_id -> play omitted: target has no enforced unique key.
-- FK candidate punting_play.drive_id -> drive omitted: target has no enforced unique key.
-- FK candidate punting_play.punting_team_id -> team omitted: target has no enforced unique key.
-- FK candidate punting_play.receiving_team_id -> team omitted: target has no enforced unique key.
-- FK candidate player_punting_game.game_id -> game omitted: target has no enforced unique key.
-- FK candidate team_punting_game.game_id -> game omitted: target has no enforced unique key.
-- FK candidate play.drive_id -> drive omitted: target has no enforced unique key.
-- FK candidate play.game_id -> game omitted: target has no enforced unique key.
-- FK candidate play_stat.game_id -> game omitted: target has no enforced unique key.
-- FK candidate play_stat.drive_id -> drive omitted: target has no enforced unique key.
-- FK candidate play_stat.play_id -> play omitted: target has no enforced unique key.
-- FK candidate playoff_matchup_slot_source.matchup_id -> matchup omitted: target has no enforced unique key.
-- FK candidate playoff_linked_game.venue_id -> venue omitted: target has no enforced unique key.
-- FK candidate playoff_advancement.matchup_id -> matchup omitted: target has no enforced unique key.
-- FK candidate passing_play.game_id -> game omitted: target has no enforced unique key.
-- FK candidate passing_play.play_id -> play omitted: target has no enforced unique key.
-- FK candidate passing_play.drive_id -> drive omitted: target has no enforced unique key.
-- FK candidate passing_play.offense_id -> team omitted: target has no enforced unique key.
-- FK candidate passing_play.defense_id -> team omitted: target has no enforced unique key.
-- FK candidate player_passing_game.game_id -> game omitted: target has no enforced unique key.
-- FK candidate team_passing_game.game_id -> game omitted: target has no enforced unique key.
-- FK candidate team_game_predicted_points_added.game_id -> game omitted: target has no enforced unique key.
-- FK candidate player_game_predicted_points_added.game_id -> game omitted: target has no enforced unique key.
-- FK candidate play_win_probability.game_id -> game omitted: target has no enforced unique key.
-- FK candidate play_win_probability.play_id -> play omitted: target has no enforced unique key.
-- FK candidate play_win_probability.home_id -> team omitted: target has no enforced unique key.
-- FK candidate play_win_probability.away_id -> team omitted: target has no enforced unique key.
-- FK candidate pregame_win_probability.game_id -> game omitted: target has no enforced unique key.
-- FK candidate live_game_team.team_id -> team omitted: target has no enforced unique key.
-- FK candidate live_game_play.team_id -> team omitted: target has no enforced unique key.
-- FK candidate live_game_play.play_type_id -> play_type omitted: target has no enforced unique key.
-- FK candidate live_game_drive.offense_id -> team omitted: target has no enforced unique key.
-- FK candidate live_game_drive.defense_id -> team omitted: target has no enforced unique key.
-- FK candidate betting_game.home_team_id -> team omitted: target has no enforced unique key.
-- FK candidate betting_game.away_team_id -> team omitted: target has no enforced unique key.
-- FK candidate game.venue_id -> venue omitted: target has no enforced unique key.
-- FK candidate game.home_id -> team omitted: target has no enforced unique key.
-- FK candidate game.away_id -> team omitted: target has no enforced unique key.
-- FK candidate game_team_stats_team.team_id -> team omitted: target has no enforced unique key.
-- FK candidate game_weather.venue_id -> venue omitted: target has no enforced unique key.
-- FK candidate recent_result.game_id -> game omitted: target has no enforced unique key.
-- FK candidate free_preview_team.team_id -> team omitted: target has no enforced unique key.
-- FK candidate series_meeting.game_id -> game omitted: target has no enforced unique key.
-- FK candidate series_meeting.home_team_id -> team omitted: target has no enforced unique key.
-- FK candidate series_meeting.away_team_id -> team omitted: target has no enforced unique key.
-- FK candidate series_meeting.winner_team_id -> team omitted: target has no enforced unique key.
-- FK candidate series_history.home_team_id -> team omitted: target has no enforced unique key.
-- FK candidate series_history.away_team_id -> team omitted: target has no enforced unique key.
-- FK candidate series_history_streak.team_id -> team omitted: target has no enforced unique key.
-- FK candidate adjusted_preview_team.team_id -> team omitted: target has no enforced unique key.
-- FK candidate team_records.team_id -> team omitted: target has no enforced unique key.
-- FK candidate drive.game_id -> game omitted: target has no enforced unique key.
-- FK candidate draft_pick.nfl_athlete_id -> player.id omitted: SQL type mismatch or missing target column.
-- FK candidate draft_pick.college_id -> team omitted: target has no enforced unique key.
-- FK candidate coach_season.team_id -> team omitted: target has no enforced unique key.
-- No scalar FK column for roster_player.recruit_ids -> recruit (Scalar ID collection name matches a component; association entity is 'roster_player_recruit_ids').
-- Model issue [union_attribute] TeamStat.statValue: Union alternatives are preserved and need modeling review.
-- Model issue [lookup_values_require_api_observation] SelectedOdds.providerId: Provider names are enumerated, but providerId-to-name pairs must come from API response data.
-- Model issue [lookup_crosswalk_requires_api_data] DraftTeam: DraftTeam has no ID field; populate NFL team IDs from DraftPick and crosswalk names to DraftTeam metadata.
-- Model issue [unresolved_foreign_key_candidate] DraftPick.collegeAthleteId: ID-shaped property has no matching component schema; relationship is not asserted.
-- Model issue [relationship_type_mismatch] DraftPick.nflAthleteId: Player reference type 'integer' differs from player ID type 'string'.

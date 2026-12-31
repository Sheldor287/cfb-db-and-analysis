# Generated from sql/ddl_schema/all.sql; do not edit by hand.
from __future__ import annotations

from sqlalchemy import (
    BigInteger, Boolean, CheckConstraint, Date, DateTime, Double, ForeignKeyConstraint,
    Identity, Index, Integer, Numeric, PrimaryKeyConstraint, REAL, Text, Time,
    UniqueConstraint, Uuid, text,
)
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import DeclarativeBase, mapped_column, relationship


class Base(DeclarativeBase):
    pass


class AdjustedGamePreview(Base):
    __tablename__ = 'adjusted_game_preview'
    __table_args__ = (
        CheckConstraint('"availability" IN (\'pregame\', \'metadata_only\')', name='ck_adjusted_game_preview_availability_enum'),
        CheckConstraint('"reason" IN (\'game_started\', \'game_completed\', \'kickoff_reached\', \'kickoff_unknown\', NULL)', name='ck_adjusted_game_preview_reason_enum'),
        ForeignKeyConstraint(['game_ref_id'], ['cfbd.game_preview_metadata.cfbd_id'], name='fk_adjusted_game_preview_game_ref_id_game_preview_metadata'),
        ForeignKeyConstraint(['analysis_ref_id'], ['cfbd.adjusted_preview_analysis.cfbd_id'], name='fk_adjusted_game_preview_analysis_ref_id_adjusted_prev_6ead125e'),
        Index('ix_adjusted_game_preview_game_ref_id', 'game_ref_id'),
        Index('ix_adjusted_game_preview_analysis_ref_id', 'analysis_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    game_ref_id = mapped_column('game_ref_id', BigInteger, nullable=False)
    availability = mapped_column('availability', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    analysis_ref_id = mapped_column('analysis_ref_id', BigInteger, nullable=True)
    game = relationship('GamePreviewMetadata', foreign_keys=[game_ref_id])
    analysis = relationship('AdjustedPreviewAnalysis', foreign_keys=[analysis_ref_id])


class AdjustedPreviewAnalysis(Base):
    __tablename__ = 'adjusted_preview_analysis'
    __table_args__ = (
        ForeignKeyConstraint(['home_ref_id'], ['cfbd.adjusted_preview_team.cfbd_id'], name='fk_adjusted_preview_analysis_home_ref_id_adjusted_preview_team'),
        ForeignKeyConstraint(['away_ref_id'], ['cfbd.adjusted_preview_team.cfbd_id'], name='fk_adjusted_preview_analysis_away_ref_id_adjusted_preview_team'),
        Index('ix_adjusted_preview_analysis_home_ref_id', 'home_ref_id'),
        Index('ix_adjusted_preview_analysis_away_ref_id', 'away_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    home_ref_id = mapped_column('home_ref_id', BigInteger, nullable=False)
    away_ref_id = mapped_column('away_ref_id', BigInteger, nullable=False)
    home = relationship('AdjustedPreviewTeam', foreign_keys=[home_ref_id])
    away = relationship('AdjustedPreviewTeam', foreign_keys=[away_ref_id])


class AdjustedPreviewTeam(Base):
    __tablename__ = 'adjusted_preview_team'
    __table_args__ = (
        ForeignKeyConstraint(['team_metrics_ref_id'], ['cfbd.preview_section_preview_adjusted_team_metrics.cfbd_id'], name='fk_adjusted_preview_team_team_metrics_ref_id_preview_s_17bca6e4'),
        ForeignKeyConstraint(['passing_ref_id'], ['cfbd.preview_section_preview_player_wepa_array.cfbd_id'], name='fk_adjusted_preview_team_passing_ref_id_preview_sectio_fefc9977'),
        ForeignKeyConstraint(['rushing_ref_id'], ['cfbd.preview_section_preview_player_wepa_array.cfbd_id'], name='fk_adjusted_preview_team_rushing_ref_id_preview_sectio_998dfabe'),
        ForeignKeyConstraint(['kicking_ref_id'], ['cfbd.preview_section_preview_kicker_paar_array.cfbd_id'], name='fk_adjusted_preview_team_kicking_ref_id_preview_sectio_106f4701'),
        Index('ix_adjusted_preview_team_team_metrics_ref_id', 'team_metrics_ref_id'),
        Index('ix_adjusted_preview_team_passing_ref_id', 'passing_ref_id'),
        Index('ix_adjusted_preview_team_rushing_ref_id', 'rushing_ref_id'),
        Index('ix_adjusted_preview_team_kicking_ref_id', 'kicking_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    team_metrics_ref_id = mapped_column('team_metrics_ref_id', BigInteger, nullable=False)
    passing_ref_id = mapped_column('passing_ref_id', BigInteger, nullable=False)
    rushing_ref_id = mapped_column('rushing_ref_id', BigInteger, nullable=False)
    kicking_ref_id = mapped_column('kicking_ref_id', BigInteger, nullable=False)
    team_metrics = relationship('PreviewSectionPreviewAdjustedTeamMetrics', foreign_keys=[team_metrics_ref_id])
    passing = relationship('PreviewSectionPreviewPlayerWepaArray', foreign_keys=[passing_ref_id])
    rushing = relationship('PreviewSectionPreviewPlayerWepaArray', foreign_keys=[rushing_ref_id])
    kicking = relationship('PreviewSectionPreviewKickerPaarArray', foreign_keys=[kicking_ref_id])


class AdjustedTeamMetrics(Base):
    __tablename__ = 'adjusted_team_metrics'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    explosiveness_allowed = mapped_column('explosiveness_allowed', Double, nullable=False)


class AdjustedTeamMetricsEpa(Base):
    __tablename__ = 'adjusted_team_metrics_epa'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.adjusted_team_metrics.cfbd_id'], name='fk_adjusted_team_metrics_epa_parent_row_id_adjusted_te_3570987e'),
        Index('ix_adjusted_team_metrics_epa_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    total = mapped_column('total', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdjustedTeamMetrics', foreign_keys=[parent_row_id])


class AdjustedTeamMetricsEpaAllowed(Base):
    __tablename__ = 'adjusted_team_metrics_epa_allowed'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.adjusted_team_metrics.cfbd_id'], name='fk_adjusted_team_metrics_epa_allowed_parent_row_id_adj_5b001d49'),
        Index('ix_adjusted_team_metrics_epa_allowed_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    total = mapped_column('total', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdjustedTeamMetrics', foreign_keys=[parent_row_id])


class AdjustedTeamMetricsRushing(Base):
    __tablename__ = 'adjusted_team_metrics_rushing'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.adjusted_team_metrics.cfbd_id'], name='fk_adjusted_team_metrics_rushing_parent_row_id_adjuste_5345c2fa'),
        Index('ix_adjusted_team_metrics_rushing_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    highlight_yards = mapped_column('highlight_yards', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdjustedTeamMetrics', foreign_keys=[parent_row_id])


class AdjustedTeamMetricsRushingAllowed(Base):
    __tablename__ = 'adjusted_team_metrics_rushing_allowed'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.adjusted_team_metrics.cfbd_id'], name='fk_adjusted_team_metrics_rushing_allowed_parent_row_id_7159ef8d'),
        Index('ix_adjusted_team_metrics_rushing_allowed_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    highlight_yards = mapped_column('highlight_yards', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdjustedTeamMetrics', foreign_keys=[parent_row_id])


class AdjustedTeamMetricsSuccessRate(Base):
    __tablename__ = 'adjusted_team_metrics_success_rate'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.adjusted_team_metrics.cfbd_id'], name='fk_adjusted_team_metrics_success_rate_parent_row_id_ad_08c06d51'),
        Index('ix_adjusted_team_metrics_success_rate_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=False)
    standard_downs = mapped_column('standard_downs', Double, nullable=False)
    total = mapped_column('total', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdjustedTeamMetrics', foreign_keys=[parent_row_id])


class AdjustedTeamMetricsSuccessRateAllowed(Base):
    __tablename__ = 'adjusted_team_metrics_success_rate_allowed'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.adjusted_team_metrics.cfbd_id'], name='fk_adjusted_team_metrics_success_rate_allowed_parent_r_210734cd'),
        Index('ix_adjusted_team_metrics_success_rate_allowed_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=False)
    standard_downs = mapped_column('standard_downs', Double, nullable=False)
    total = mapped_column('total', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdjustedTeamMetrics', foreign_keys=[parent_row_id])


class AdvancedBoxScore(Base):
    __tablename__ = 'advanced_box_score'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)


class AdvancedBoxScoreError(Base):
    __tablename__ = 'advanced_box_score_error'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    message = mapped_column('message', Text, nullable=False)


class AdvancedBoxScoreGameInfo(Base):
    __tablename__ = 'advanced_box_score_game_info'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score.cfbd_id'], name='fk_advanced_box_score_game_info_parent_row_id_advanced_1f77a89a'),
        Index('ix_advanced_box_score_game_info_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    excitement = mapped_column('excitement', Double, nullable=False)
    home_winner = mapped_column('home_winner', Boolean, nullable=False)
    away_win_prob = mapped_column('away_win_prob', Double, nullable=False)
    away_points = mapped_column('away_points', Integer, nullable=False)
    away_team = mapped_column('away_team', Text, nullable=False)
    home_win_prob = mapped_column('home_win_prob', Double, nullable=False)
    home_points = mapped_column('home_points', Integer, nullable=False)
    home_team = mapped_column('home_team', Text, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScore', foreign_keys=[parent_row_id])


class AdvancedBoxScorePlayers(Base):
    __tablename__ = 'advanced_box_score_players'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score.cfbd_id'], name='fk_advanced_box_score_players_parent_row_id_advanced_box_score'),
        Index('ix_advanced_box_score_players_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScore', foreign_keys=[parent_row_id])


class AdvancedBoxScoreTeams(Base):
    __tablename__ = 'advanced_box_score_teams'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score.cfbd_id'], name='fk_advanced_box_score_teams_parent_row_id_advanced_box_score'),
        Index('ix_advanced_box_score_teams_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScore', foreign_keys=[parent_row_id])


class AdvancedGameStat(Base):
    __tablename__ = 'advanced_game_stat'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'allstar\', \'postseason\', \'preseason\', \'regular\', \'spring_postseason\', \'spring_regular\')', name='ck_advanced_game_stat_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    opponent = mapped_column('opponent', Text, nullable=False)


class AdvancedGameStatDefense(Base):
    __tablename__ = 'advanced_game_stat_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat.cfbd_id'], name='fk_advanced_game_stat_defense_parent_row_id_advanced_game_stat'),
        Index('ix_advanced_game_stat_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    open_field_yards_total = mapped_column('open_field_yards_total', Integer, nullable=True)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Integer, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Integer, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    drives = mapped_column('drives', Integer, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStat', foreign_keys=[parent_row_id])


class AdvancedGameStatDefensePassingDowns(Base):
    __tablename__ = 'advanced_game_stat_defense_passing_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_defense.cfbd_id'], name='fk_advanced_game_stat_defense_passing_downs_parent_row_e8e4763b'),
        Index('ix_advanced_game_stat_defense_passing_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatDefense', foreign_keys=[parent_row_id])


class AdvancedGameStatDefensePassingPlays(Base):
    __tablename__ = 'advanced_game_stat_defense_passing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_defense.cfbd_id'], name='fk_advanced_game_stat_defense_passing_plays_parent_row_3618c115'),
        Index('ix_advanced_game_stat_defense_passing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatDefense', foreign_keys=[parent_row_id])


class AdvancedGameStatDefenseRushingPlays(Base):
    __tablename__ = 'advanced_game_stat_defense_rushing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_defense.cfbd_id'], name='fk_advanced_game_stat_defense_rushing_plays_parent_row_0a817c69'),
        Index('ix_advanced_game_stat_defense_rushing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatDefense', foreign_keys=[parent_row_id])


class AdvancedGameStatDefenseStandardDowns(Base):
    __tablename__ = 'advanced_game_stat_defense_standard_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_defense.cfbd_id'], name='fk_advanced_game_stat_defense_standard_downs_parent_ro_5ea505f5'),
        Index('ix_advanced_game_stat_defense_standard_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatDefense', foreign_keys=[parent_row_id])


class AdvancedGameStatOffense(Base):
    __tablename__ = 'advanced_game_stat_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat.cfbd_id'], name='fk_advanced_game_stat_offense_parent_row_id_advanced_game_stat'),
        Index('ix_advanced_game_stat_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    open_field_yards_total = mapped_column('open_field_yards_total', Integer, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=True)
    second_level_yards_total = mapped_column('second_level_yards_total', Integer, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Integer, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    drives = mapped_column('drives', Integer, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStat', foreign_keys=[parent_row_id])


class AdvancedGameStatOffensePassingDowns(Base):
    __tablename__ = 'advanced_game_stat_offense_passing_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_offense.cfbd_id'], name='fk_advanced_game_stat_offense_passing_downs_parent_row_c98ec151'),
        Index('ix_advanced_game_stat_offense_passing_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatOffense', foreign_keys=[parent_row_id])


class AdvancedGameStatOffensePassingPlays(Base):
    __tablename__ = 'advanced_game_stat_offense_passing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_offense.cfbd_id'], name='fk_advanced_game_stat_offense_passing_plays_parent_row_6e0d9fc1'),
        Index('ix_advanced_game_stat_offense_passing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatOffense', foreign_keys=[parent_row_id])


class AdvancedGameStatOffenseRushingPlays(Base):
    __tablename__ = 'advanced_game_stat_offense_rushing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_offense.cfbd_id'], name='fk_advanced_game_stat_offense_rushing_plays_parent_row_9ae7c679'),
        Index('ix_advanced_game_stat_offense_rushing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatOffense', foreign_keys=[parent_row_id])


class AdvancedGameStatOffenseStandardDowns(Base):
    __tablename__ = 'advanced_game_stat_offense_standard_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_game_stat_offense.cfbd_id'], name='fk_advanced_game_stat_offense_standard_downs_parent_ro_fcdc8f5c'),
        Index('ix_advanced_game_stat_offense_standard_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedGameStatOffense', foreign_keys=[parent_row_id])


class AdvancedSeasonStat(Base):
    __tablename__ = 'advanced_season_stat'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)


class AdvancedSeasonStatDefense(Base):
    __tablename__ = 'advanced_season_stat_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat.cfbd_id'], name='fk_advanced_season_stat_defense_parent_row_id_advanced_0a4f09af'),
        Index('ix_advanced_season_stat_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    points_per_opportunity = mapped_column('points_per_opportunity', Double, nullable=False)
    total_opportunies = mapped_column('total_opportunies', Integer, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Integer, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Integer, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Integer, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    drives = mapped_column('drives', Integer, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStat', foreign_keys=[parent_row_id])


class AdvancedSeasonStatDefenseFieldPosition(Base):
    __tablename__ = 'advanced_season_stat_defense_field_position'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_defense.cfbd_id'], name='fk_advanced_season_stat_defense_field_position_parent__10297859'),
        Index('ix_advanced_season_stat_defense_field_position_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    average_predicted_points = mapped_column('average_predicted_points', Double, nullable=True)
    average_start = mapped_column('average_start', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatDefense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatDefenseHavoc(Base):
    __tablename__ = 'advanced_season_stat_defense_havoc'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_defense.cfbd_id'], name='fk_advanced_season_stat_defense_havoc_parent_row_id_ad_76d5ca1f'),
        Index('ix_advanced_season_stat_defense_havoc_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db = mapped_column('db', Double, nullable=True)
    front_seven = mapped_column('front_seven', Double, nullable=True)
    total = mapped_column('total', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatDefense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatDefensePassingDowns(Base):
    __tablename__ = 'advanced_season_stat_defense_passing_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_defense.cfbd_id'], name='fk_advanced_season_stat_defense_passing_downs_parent_r_fc969fca'),
        Index('ix_advanced_season_stat_defense_passing_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatDefense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatDefensePassingPlays(Base):
    __tablename__ = 'advanced_season_stat_defense_passing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_defense.cfbd_id'], name='fk_advanced_season_stat_defense_passing_plays_parent_r_bdc0dd8c'),
        Index('ix_advanced_season_stat_defense_passing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatDefense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatDefenseRushingPlays(Base):
    __tablename__ = 'advanced_season_stat_defense_rushing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_defense.cfbd_id'], name='fk_advanced_season_stat_defense_rushing_plays_parent_r_bb132bd1'),
        Index('ix_advanced_season_stat_defense_rushing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatDefense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatDefenseStandardDowns(Base):
    __tablename__ = 'advanced_season_stat_defense_standard_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_defense.cfbd_id'], name='fk_advanced_season_stat_defense_standard_downs_parent__e0f16d88'),
        Index('ix_advanced_season_stat_defense_standard_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatDefense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatOffense(Base):
    __tablename__ = 'advanced_season_stat_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat.cfbd_id'], name='fk_advanced_season_stat_offense_parent_row_id_advanced_89bede8c'),
        Index('ix_advanced_season_stat_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    points_per_opportunity = mapped_column('points_per_opportunity', Double, nullable=False)
    total_opportunies = mapped_column('total_opportunies', Integer, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Integer, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Integer, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Integer, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    drives = mapped_column('drives', Integer, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStat', foreign_keys=[parent_row_id])


class AdvancedSeasonStatOffenseFieldPosition(Base):
    __tablename__ = 'advanced_season_stat_offense_field_position'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_offense.cfbd_id'], name='fk_advanced_season_stat_offense_field_position_parent__705f81ef'),
        Index('ix_advanced_season_stat_offense_field_position_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    average_predicted_points = mapped_column('average_predicted_points', Double, nullable=True)
    average_start = mapped_column('average_start', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatOffense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatOffenseHavoc(Base):
    __tablename__ = 'advanced_season_stat_offense_havoc'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_offense.cfbd_id'], name='fk_advanced_season_stat_offense_havoc_parent_row_id_ad_fe2316a2'),
        Index('ix_advanced_season_stat_offense_havoc_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db = mapped_column('db', Double, nullable=True)
    front_seven = mapped_column('front_seven', Double, nullable=True)
    total = mapped_column('total', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatOffense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatOffensePassingDowns(Base):
    __tablename__ = 'advanced_season_stat_offense_passing_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_offense.cfbd_id'], name='fk_advanced_season_stat_offense_passing_downs_parent_r_24e7eca9'),
        Index('ix_advanced_season_stat_offense_passing_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatOffense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatOffensePassingPlays(Base):
    __tablename__ = 'advanced_season_stat_offense_passing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_offense.cfbd_id'], name='fk_advanced_season_stat_offense_passing_plays_parent_r_8b1bb4d0'),
        Index('ix_advanced_season_stat_offense_passing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatOffense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatOffenseRushingPlays(Base):
    __tablename__ = 'advanced_season_stat_offense_rushing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_offense.cfbd_id'], name='fk_advanced_season_stat_offense_rushing_plays_parent_r_ee572b89'),
        Index('ix_advanced_season_stat_offense_rushing_plays_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatOffense', foreign_keys=[parent_row_id])


class AdvancedSeasonStatOffenseStandardDowns(Base):
    __tablename__ = 'advanced_season_stat_offense_standard_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_season_stat_offense.cfbd_id'], name='fk_advanced_season_stat_offense_standard_downs_parent__1c2dfafd'),
        Index('ix_advanced_season_stat_offense_standard_downs_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedSeasonStatOffense', foreign_keys=[parent_row_id])


class AggregatedTeamRecruiting(Base):
    __tablename__ = 'aggregated_team_recruiting'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    position_group = mapped_column('position_group', Text, nullable=True)
    average_rating = mapped_column('average_rating', Double, nullable=False)
    total_rating = mapped_column('total_rating', Double, nullable=False)
    commits = mapped_column('commits', Integer, nullable=False)
    average_stars = mapped_column('average_stars', Double, nullable=False)


class BettingGame(Base):
    __tablename__ = 'betting_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_betting_game_season_type_enum'),
        CheckConstraint('"home_classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_betting_game_home_classification_enum'),
        CheckConstraint('"away_classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_betting_game_away_classification_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    home_team_id = mapped_column('home_team_id', Integer, nullable=False)
    home_team = mapped_column('home_team', Text, nullable=False)
    home_conference = mapped_column('home_conference', Text, nullable=True)
    home_classification = mapped_column('home_classification', Text, nullable=True)
    home_score = mapped_column('home_score', Integer, nullable=True)
    away_team_id = mapped_column('away_team_id', Integer, nullable=False)
    away_team = mapped_column('away_team', Text, nullable=False)
    away_conference = mapped_column('away_conference', Text, nullable=True)
    away_classification = mapped_column('away_classification', Text, nullable=True)
    away_score = mapped_column('away_score', Integer, nullable=True)


class CalendarWeek(Base):
    __tablename__ = 'calendar_week'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_calendar_week_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    end_date = mapped_column('end_date', DateTime(timezone=True), nullable=False)
    first_game_start = mapped_column('first_game_start', DateTime(timezone=True), nullable=False)
    last_game_start = mapped_column('last_game_start', DateTime(timezone=True), nullable=False)


class CfpPlayoff(Base):
    __tablename__ = 'cfp_playoff'
    __table_args__ = (
        CheckConstraint('"competition" IN (\'cfp\')', name='ck_cfp_playoff_competition_enum'),
        CheckConstraint('"status" IN (\'scheduled\', \'selected\', \'in_progress\', \'completed\')', name='ck_cfp_playoff_status_enum'),
        ForeignKeyConstraint(['champion_ref_id'], ['cfbd.playoff_team.cfbd_id'], name='fk_cfp_playoff_champion_ref_id_playoff_team'),
        Index('ix_cfp_playoff_champion_ref_id', 'champion_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    competition = mapped_column('competition', Text, nullable=False)
    format = mapped_column('format', Text, nullable=False)
    team_count = mapped_column('team_count', Integer, nullable=False)
    status = mapped_column('status', Text, nullable=False)
    champion_ref_id = mapped_column('champion_ref_id', BigInteger, nullable=True)
    champion = relationship('PlayoffTeam', foreign_keys=[champion_ref_id])


class CfpPlayoffNotFound(Base):
    __tablename__ = 'cfp_playoff_not_found'
    __table_args__ = (
        CheckConstraint('"message" IN (\'CFP playoff not found\')', name='ck_cfp_playoff_not_found_message_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    message = mapped_column('message', Text, nullable=False)


class Coach(Base):
    __tablename__ = 'coach'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    first_name = mapped_column('first_name', Text, nullable=False)
    last_name = mapped_column('last_name', Text, nullable=False)
    hire_date = mapped_column('hire_date', DateTime(timezone=True), nullable=True)


class CoachAlmaMater(Base):
    __tablename__ = 'coach_alma_mater'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    school = mapped_column('school', Text, nullable=False)


class CoachCareer(Base):
    __tablename__ = 'coach_career'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    games = mapped_column('games', Integer, nullable=False)
    wins = mapped_column('wins', Integer, nullable=False)
    losses = mapped_column('losses', Integer, nullable=False)
    ties = mapped_column('ties', Integer, nullable=False)
    win_percentage = mapped_column('win_percentage', Double, nullable=True)
    seasons = mapped_column('seasons', Integer, nullable=False)
    teams = mapped_column('teams', Integer, nullable=False)
    first_year = mapped_column('first_year', Integer, nullable=False)
    last_year = mapped_column('last_year', Integer, nullable=False)


class CoachCfpContext(Base):
    __tablename__ = 'coach_cfp_context'
    __table_args__ = (
        CheckConstraint('"outcome" IN (\'active\', \'eliminated\', \'champion\')', name='ck_coach_cfp_context_outcome_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    appeared = mapped_column('appeared', Boolean, nullable=False)
    seed = mapped_column('seed', Integer, nullable=True)
    outcome = mapped_column('outcome', Text, nullable=True)


class CoachDraftContext(Base):
    __tablename__ = 'coach_draft_context'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    total_picks = mapped_column('total_picks', Integer, nullable=False)
    first_round_picks = mapped_column('first_round_picks', Integer, nullable=False)


class CoachNotFound(Base):
    __tablename__ = 'coach_not_found'
    __table_args__ = (
        CheckConstraint('"message" IN (\'Coach not found\')', name='ck_coach_not_found_message_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    message = mapped_column('message', Text, nullable=False)


class CoachPollResume(Base):
    __tablename__ = 'coach_poll_resume'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    preseason_rank = mapped_column('preseason_rank', Integer, nullable=True)
    postseason_rank = mapped_column('postseason_rank', Integer, nullable=True)
    best_rank = mapped_column('best_rank', Integer, nullable=True)
    weeks_ranked = mapped_column('weeks_ranked', Integer, nullable=False)
    weeks_top_ten = mapped_column('weeks_top_ten', Integer, nullable=False)


class CoachProfile(Base):
    __tablename__ = 'coach_profile'
    __table_args__ = (
        ForeignKeyConstraint(['current_team_ref_id'], ['cfbd.coach_season_team_reference.cfbd_id'], name='fk_coach_profile_current_team_ref_id_coach_season_team_fbc77b5c'),
        ForeignKeyConstraint(['career_ref_id'], ['cfbd.coach_career.cfbd_id'], name='fk_coach_profile_career_ref_id_coach_career'),
        ForeignKeyConstraint(['alma_mater_ref_id'], ['cfbd.coach_alma_mater.cfbd_id'], name='fk_coach_profile_alma_mater_ref_id_coach_alma_mater'),
        ForeignKeyConstraint(['wikidata_id'], ['cfbd.wikidata_entity.wikidata_id'], name='fk_coach_profile_wikidata_id_wikidata_entity'),
        Index('ix_coach_profile_current_team_ref_id', 'current_team_ref_id'),
        Index('ix_coach_profile_career_ref_id', 'career_ref_id'),
        Index('ix_coach_profile_alma_mater_ref_id', 'alma_mater_ref_id'),
        Index('ix_coach_profile_wikidata_id', 'wikidata_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    first_name = mapped_column('first_name', Text, nullable=False)
    last_name = mapped_column('last_name', Text, nullable=False)
    display_name = mapped_column('display_name', Text, nullable=True)
    current_team_ref_id = mapped_column('current_team_ref_id', BigInteger, nullable=True)
    career_ref_id = mapped_column('career_ref_id', BigInteger, nullable=False)
    birth_date = mapped_column('birth_date', Text, nullable=True)
    alma_mater_ref_id = mapped_column('alma_mater_ref_id', BigInteger, nullable=True)
    graduation_year = mapped_column('graduation_year', Integer, nullable=True)
    wikidata_id = mapped_column('wikidata_id', Text, nullable=True)
    hall_of_fame_year = mapped_column('hall_of_fame_year', Integer, nullable=True)
    current_team = relationship('CoachSeasonTeamReference', foreign_keys=[current_team_ref_id])
    career = relationship('CoachCareer', foreign_keys=[career_ref_id])
    alma_mater = relationship('CoachAlmaMater', foreign_keys=[alma_mater_ref_id])
    wikidata = relationship('WikidataEntity', foreign_keys=[wikidata_id])


class CoachRatingContext(Base):
    __tablename__ = 'coach_rating_context'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    sp_special_teams = mapped_column('sp_special_teams', Double, nullable=True)
    strength_of_schedule = mapped_column('strength_of_schedule', Double, nullable=True)
    second_order_wins = mapped_column('second_order_wins', Double, nullable=True)
    fpi = mapped_column('fpi', Double, nullable=True)


class CoachRatingContextYearOverYear(Base):
    __tablename__ = 'coach_rating_context_year_over_year'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.coach_rating_context.cfbd_id'], name='fk_coach_rating_context_year_over_year_parent_row_id_c_3468dd7e'),
        Index('ix_coach_rating_context_year_over_year_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    sp_overall = mapped_column('sp_overall', Double, nullable=True)
    srs = mapped_column('srs', Double, nullable=True)
    wins = mapped_column('wins', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('CoachRatingContext', foreign_keys=[parent_row_id])


class CoachRecord(Base):
    __tablename__ = 'coach_record'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    games = mapped_column('games', Integer, nullable=False)
    wins = mapped_column('wins', Integer, nullable=False)
    losses = mapped_column('losses', Integer, nullable=False)
    ties = mapped_column('ties', Integer, nullable=False)
    win_percentage = mapped_column('win_percentage', Double, nullable=True)


class CoachRecordSplits(Base):
    __tablename__ = 'coach_record_splits'
    __table_args__ = (
        ForeignKeyConstraint(['conference_ref_id'], ['cfbd.coach_record.cfbd_id'], name='fk_coach_record_splits_conference_ref_id_coach_record'),
        ForeignKeyConstraint(['postseason_ref_id'], ['cfbd.coach_record.cfbd_id'], name='fk_coach_record_splits_postseason_ref_id_coach_record'),
        ForeignKeyConstraint(['home_ref_id'], ['cfbd.coach_record.cfbd_id'], name='fk_coach_record_splits_home_ref_id_coach_record'),
        ForeignKeyConstraint(['away_ref_id'], ['cfbd.coach_record.cfbd_id'], name='fk_coach_record_splits_away_ref_id_coach_record'),
        ForeignKeyConstraint(['neutral_ref_id'], ['cfbd.coach_record.cfbd_id'], name='fk_coach_record_splits_neutral_ref_id_coach_record'),
        Index('ix_coach_record_splits_conference_ref_id', 'conference_ref_id'),
        Index('ix_coach_record_splits_postseason_ref_id', 'postseason_ref_id'),
        Index('ix_coach_record_splits_home_ref_id', 'home_ref_id'),
        Index('ix_coach_record_splits_away_ref_id', 'away_ref_id'),
        Index('ix_coach_record_splits_neutral_ref_id', 'neutral_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    conference_ref_id = mapped_column('conference_ref_id', BigInteger, nullable=False)
    postseason_ref_id = mapped_column('postseason_ref_id', BigInteger, nullable=False)
    home_ref_id = mapped_column('home_ref_id', BigInteger, nullable=False)
    away_ref_id = mapped_column('away_ref_id', BigInteger, nullable=False)
    neutral_ref_id = mapped_column('neutral_ref_id', BigInteger, nullable=False)
    conference = relationship('CoachRecord', foreign_keys=[conference_ref_id])
    postseason = relationship('CoachRecord', foreign_keys=[postseason_ref_id])
    home = relationship('CoachRecord', foreign_keys=[home_ref_id])
    away = relationship('CoachRecord', foreign_keys=[away_ref_id])
    neutral = relationship('CoachRecord', foreign_keys=[neutral_ref_id])


class CoachRecruitingContext(Base):
    __tablename__ = 'coach_recruiting_context'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rank = mapped_column('rank', Integer, nullable=True)
    points = mapped_column('points', Double, nullable=True)
    talent = mapped_column('talent', Double, nullable=True)


class CoachReference(Base):
    __tablename__ = 'coach_reference'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    first_name = mapped_column('first_name', Text, nullable=False)
    last_name = mapped_column('last_name', Text, nullable=False)


class CoachScoring(Base):
    __tablename__ = 'coach_scoring'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    points_for = mapped_column('points_for', Integer, nullable=False)
    points_against = mapped_column('points_against', Integer, nullable=False)
    average_point_differential = mapped_column('average_point_differential', Double, nullable=True)


class CoachSeason(Base):
    __tablename__ = 'coach_season'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    school = mapped_column('school', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    games = mapped_column('games', Integer, nullable=False)
    wins = mapped_column('wins', Integer, nullable=False)
    losses = mapped_column('losses', Integer, nullable=False)
    ties = mapped_column('ties', Integer, nullable=False)
    win_percentage = mapped_column('win_percentage', Double, nullable=True)
    preseason_rank = mapped_column('preseason_rank', Integer, nullable=True)
    postseason_rank = mapped_column('postseason_rank', Integer, nullable=True)
    srs = mapped_column('srs', Double, nullable=True)
    sp_overall = mapped_column('sp_overall', Double, nullable=True)
    sp_offense = mapped_column('sp_offense', Double, nullable=True)
    sp_defense = mapped_column('sp_defense', Double, nullable=True)


class CoachSeasonTeamReference(Base):
    __tablename__ = 'coach_season_team_reference'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    school = mapped_column('school', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)


class CoachTeamReference(Base):
    __tablename__ = 'coach_team_reference'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    school = mapped_column('school', Text, nullable=False)


class CoachTenure(Base):
    __tablename__ = 'coach_tenure'
    __table_args__ = (
        ForeignKeyConstraint(['coach_ref_id'], ['cfbd.coach_reference.cfbd_id'], name='fk_coach_tenure_coach_ref_id_coach_reference'),
        ForeignKeyConstraint(['team_ref_id'], ['cfbd.coach_team_reference.cfbd_id'], name='fk_coach_tenure_team_ref_id_coach_team_reference'),
        ForeignKeyConstraint(['record_ref_id'], ['cfbd.coach_record.cfbd_id'], name='fk_coach_tenure_record_ref_id_coach_record'),
        Index('ix_coach_tenure_coach_ref_id', 'coach_ref_id'),
        Index('ix_coach_tenure_team_ref_id', 'team_ref_id'),
        Index('ix_coach_tenure_record_ref_id', 'record_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    coach_ref_id = mapped_column('coach_ref_id', BigInteger, nullable=False)
    team_ref_id = mapped_column('team_ref_id', BigInteger, nullable=False)
    hire_date = mapped_column('hire_date', Text, nullable=True)
    start_year = mapped_column('start_year', Integer, nullable=False)
    end_year = mapped_column('end_year', Integer, nullable=True)
    effective_start = mapped_column('effective_start', DateTime(timezone=True), nullable=True)
    effective_end = mapped_column('effective_end', DateTime(timezone=True), nullable=True)
    is_interim = mapped_column('is_interim', Boolean, nullable=False)
    active = mapped_column('active', Boolean, nullable=False)
    seasons = mapped_column('seasons', Integer, nullable=False)
    record_ref_id = mapped_column('record_ref_id', BigInteger, nullable=False)
    attribution_complete = mapped_column('attribution_complete', Boolean, nullable=False)
    coach = relationship('CoachReference', foreign_keys=[coach_ref_id])
    team = relationship('CoachTeamReference', foreign_keys=[team_ref_id])
    record = relationship('CoachRecord', foreign_keys=[record_ref_id])


class Conference(Base):
    __tablename__ = 'conference'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_conference_classification_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    short_name = mapped_column('short_name', Text, nullable=True)
    abbreviation = mapped_column('abbreviation', Text, nullable=True)
    classification = mapped_column('classification', Text, nullable=True)
    member_count = mapped_column('member_count', Integer, nullable=False)


class ConferenceSp(Base):
    __tablename__ = 'conference_sp'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    rating = mapped_column('rating', Double, nullable=False)
    second_order_wins = mapped_column('second_order_wins', Double, nullable=True)
    sos = mapped_column('sos', Double, nullable=True)


class ConferenceSpDefense(Base):
    __tablename__ = 'conference_sp_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.conference_sp.cfbd_id'], name='fk_conference_sp_defense_parent_row_id_conference_sp'),
        Index('ix_conference_sp_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    passing = mapped_column('passing', Double, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success = mapped_column('success', Double, nullable=True)
    rating = mapped_column('rating', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ConferenceSp', foreign_keys=[parent_row_id])


class ConferenceSpDefenseHavoc(Base):
    __tablename__ = 'conference_sp_defense_havoc'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.conference_sp_defense.cfbd_id'], name='fk_conference_sp_defense_havoc_parent_row_id_conferenc_5cc2dad7'),
        Index('ix_conference_sp_defense_havoc_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db = mapped_column('db', Double, nullable=True)
    front_seven = mapped_column('front_seven', Double, nullable=True)
    total = mapped_column('total', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ConferenceSpDefense', foreign_keys=[parent_row_id])


class ConferenceSpOffense(Base):
    __tablename__ = 'conference_sp_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.conference_sp.cfbd_id'], name='fk_conference_sp_offense_parent_row_id_conference_sp'),
        Index('ix_conference_sp_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    pace = mapped_column('pace', Double, nullable=True)
    run_rate = mapped_column('run_rate', Double, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    passing = mapped_column('passing', Double, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success = mapped_column('success', Double, nullable=True)
    rating = mapped_column('rating', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ConferenceSp', foreign_keys=[parent_row_id])


class ConferenceSpSpecialTeams(Base):
    __tablename__ = 'conference_sp_special_teams'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.conference_sp.cfbd_id'], name='fk_conference_sp_special_teams_parent_row_id_conference_sp'),
        Index('ix_conference_sp_special_teams_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rating = mapped_column('rating', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ConferenceSp', foreign_keys=[parent_row_id])


class DetailedCoachSeason(Base):
    __tablename__ = 'detailed_coach_season'
    __table_args__ = (
        ForeignKeyConstraint(['coach_ref_id'], ['cfbd.coach_reference.cfbd_id'], name='fk_detailed_coach_season_coach_ref_id_coach_reference'),
        ForeignKeyConstraint(['team_ref_id'], ['cfbd.coach_season_team_reference.cfbd_id'], name='fk_detailed_coach_season_team_ref_id_coach_season_team_11062762'),
        ForeignKeyConstraint(['team_metrics_ref_id'], ['cfbd.coach_rating_context.cfbd_id'], name='fk_detailed_coach_season_team_metrics_ref_id_coach_rat_f416ff0e'),
        ForeignKeyConstraint(['recruiting_ref_id'], ['cfbd.coach_recruiting_context.cfbd_id'], name='fk_detailed_coach_season_recruiting_ref_id_coach_recru_3ec13b7f'),
        ForeignKeyConstraint(['poll_resume_ref_id'], ['cfbd.coach_poll_resume.cfbd_id'], name='fk_detailed_coach_season_poll_resume_ref_id_coach_poll_resume'),
        ForeignKeyConstraint(['record_splits_ref_id'], ['cfbd.coach_record_splits.cfbd_id'], name='fk_detailed_coach_season_record_splits_ref_id_coach_re_46c6659c'),
        ForeignKeyConstraint(['scoring_ref_id'], ['cfbd.coach_scoring.cfbd_id'], name='fk_detailed_coach_season_scoring_ref_id_coach_scoring'),
        ForeignKeyConstraint(['cfp_ref_id'], ['cfbd.coach_cfp_context.cfbd_id'], name='fk_detailed_coach_season_cfp_ref_id_coach_cfp_context'),
        ForeignKeyConstraint(['draft_following_season_ref_id'], ['cfbd.coach_draft_context.cfbd_id'], name='fk_detailed_coach_season_draft_following_season_ref_id_9057df6c'),
        Index('ix_detailed_coach_season_coach_ref_id', 'coach_ref_id'),
        Index('ix_detailed_coach_season_team_ref_id', 'team_ref_id'),
        Index('ix_detailed_coach_season_team_metrics_ref_id', 'team_metrics_ref_id'),
        Index('ix_detailed_coach_season_recruiting_ref_id', 'recruiting_ref_id'),
        Index('ix_detailed_coach_season_poll_resume_ref_id', 'poll_resume_ref_id'),
        Index('ix_detailed_coach_season_record_splits_ref_id', 'record_splits_ref_id'),
        Index('ix_detailed_coach_season_scoring_ref_id', 'scoring_ref_id'),
        Index('ix_detailed_coach_season_cfp_ref_id', 'cfp_ref_id'),
        Index('ix_detailed_coach_season_draft_following_season_ref_id', 'draft_following_season_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    games = mapped_column('games', Integer, nullable=False)
    wins = mapped_column('wins', Integer, nullable=False)
    losses = mapped_column('losses', Integer, nullable=False)
    ties = mapped_column('ties', Integer, nullable=False)
    win_percentage = mapped_column('win_percentage', Double, nullable=True)
    coach_ref_id = mapped_column('coach_ref_id', BigInteger, nullable=False)
    team_ref_id = mapped_column('team_ref_id', BigInteger, nullable=False)
    year = mapped_column('year', Integer, nullable=False)
    preseason_rank = mapped_column('preseason_rank', Integer, nullable=True)
    postseason_rank = mapped_column('postseason_rank', Integer, nullable=True)
    srs = mapped_column('srs', Double, nullable=True)
    sp_overall = mapped_column('sp_overall', Double, nullable=True)
    sp_offense = mapped_column('sp_offense', Double, nullable=True)
    sp_defense = mapped_column('sp_defense', Double, nullable=True)
    team_metrics_ref_id = mapped_column('team_metrics_ref_id', BigInteger, nullable=False)
    recruiting_ref_id = mapped_column('recruiting_ref_id', BigInteger, nullable=False)
    poll_resume_ref_id = mapped_column('poll_resume_ref_id', BigInteger, nullable=True)
    attribution_complete = mapped_column('attribution_complete', Boolean, nullable=False)
    record_splits_ref_id = mapped_column('record_splits_ref_id', BigInteger, nullable=True)
    scoring_ref_id = mapped_column('scoring_ref_id', BigInteger, nullable=True)
    cfp_ref_id = mapped_column('cfp_ref_id', BigInteger, nullable=False)
    draft_following_season_ref_id = mapped_column('draft_following_season_ref_id', BigInteger, nullable=True)
    coach = relationship('CoachReference', foreign_keys=[coach_ref_id])
    team = relationship('CoachSeasonTeamReference', foreign_keys=[team_ref_id])
    team_metrics = relationship('CoachRatingContext', foreign_keys=[team_metrics_ref_id])
    recruiting = relationship('CoachRecruitingContext', foreign_keys=[recruiting_ref_id])
    poll_resume = relationship('CoachPollResume', foreign_keys=[poll_resume_ref_id])
    record_splits = relationship('CoachRecordSplits', foreign_keys=[record_splits_ref_id])
    scoring = relationship('CoachScoring', foreign_keys=[scoring_ref_id])
    cfp = relationship('CoachCfpContext', foreign_keys=[cfp_ref_id])
    draft_following_season = relationship('CoachDraftContext', foreign_keys=[draft_following_season_ref_id])


class DraftPick(Base):
    __tablename__ = 'draft_pick'
    __table_args__ = (
        ForeignKeyConstraint(['nfl_team_id'], ['cfbd.nfl_team.nfl_team_id'], name='fk_draft_pick_nfl_team_id_nfl_team'),
        Index('ix_draft_pick_nfl_team_id', 'nfl_team_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    college_athlete_id = mapped_column('college_athlete_id', Integer, nullable=True)
    nfl_athlete_id = mapped_column('nfl_athlete_id', Integer, nullable=False)
    college_id = mapped_column('college_id', Integer, nullable=False)
    college_team = mapped_column('college_team', Text, nullable=False)
    college_conference = mapped_column('college_conference', Text, nullable=True)
    nfl_team_id = mapped_column('nfl_team_id', Integer, nullable=False)
    nfl_team = mapped_column('nfl_team', Text, nullable=False)
    year = mapped_column('year', Integer, nullable=False)
    overall = mapped_column('overall', Integer, nullable=False)
    round = mapped_column('round', Integer, nullable=False)
    pick = mapped_column('pick', Integer, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    height = mapped_column('height', Double, nullable=True)
    weight = mapped_column('weight', Integer, nullable=True)
    pre_draft_ranking = mapped_column('pre_draft_ranking', Integer, nullable=True)
    pre_draft_position_ranking = mapped_column('pre_draft_position_ranking', Integer, nullable=True)
    pre_draft_grade = mapped_column('pre_draft_grade', Integer, nullable=True)
    nfl_team_2 = relationship('NflTeam', foreign_keys=[nfl_team_id])


class DraftPickHometownInfo(Base):
    __tablename__ = 'draft_pick_hometown_info'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.draft_pick.cfbd_id'], name='fk_draft_pick_hometown_info_parent_row_id_draft_pick'),
        Index('ix_draft_pick_hometown_info_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    county_fips = mapped_column('county_fips', Text, nullable=True)
    longitude = mapped_column('longitude', Text, nullable=True)
    latitude = mapped_column('latitude', Text, nullable=True)
    country = mapped_column('country', Text, nullable=True)
    state = mapped_column('state', Text, nullable=True)
    city = mapped_column('city', Text, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('DraftPick', foreign_keys=[parent_row_id])


class DraftPosition(Base):
    __tablename__ = 'draft_position'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    name = mapped_column('name', Text, nullable=False)
    abbreviation = mapped_column('abbreviation', Text, nullable=False)


class DraftTeam(Base):
    __tablename__ = 'draft_team'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    location = mapped_column('location', Text, nullable=False)
    nickname = mapped_column('nickname', Text, nullable=True)
    display_name = mapped_column('display_name', Text, nullable=True)
    logo = mapped_column('logo', Text, nullable=True)


class Drive(Base):
    __tablename__ = 'drive'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    offense = mapped_column('offense', Text, nullable=False)
    offense_conference = mapped_column('offense_conference', Text, nullable=True)
    defense = mapped_column('defense', Text, nullable=False)
    defense_conference = mapped_column('defense_conference', Text, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    drive_number = mapped_column('drive_number', Integer, nullable=True)
    scoring = mapped_column('scoring', Boolean, nullable=False)
    start_period = mapped_column('start_period', Integer, nullable=False)
    start_yardline = mapped_column('start_yardline', Integer, nullable=False)
    start_yards_to_goal = mapped_column('start_yards_to_goal', Integer, nullable=False)
    end_period = mapped_column('end_period', Integer, nullable=False)
    end_yardline = mapped_column('end_yardline', Integer, nullable=False)
    end_yards_to_goal = mapped_column('end_yards_to_goal', Integer, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    yards = mapped_column('yards', Integer, nullable=False)
    drive_result = mapped_column('drive_result', Text, nullable=False)
    is_home_offense = mapped_column('is_home_offense', Boolean, nullable=False)
    start_offense_score = mapped_column('start_offense_score', Integer, nullable=False)
    start_defense_score = mapped_column('start_defense_score', Integer, nullable=False)
    end_offense_score = mapped_column('end_offense_score', Integer, nullable=False)
    end_defense_score = mapped_column('end_defense_score', Integer, nullable=False)


class DriveElapsed(Base):
    __tablename__ = 'drive_elapsed'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.drive.cfbd_id'], name='fk_drive_elapsed_parent_row_id_drive'),
        Index('ix_drive_elapsed_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    seconds = mapped_column('seconds', Integer, nullable=True)
    minutes = mapped_column('minutes', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('Drive', foreign_keys=[parent_row_id])


class DriveEndTime(Base):
    __tablename__ = 'drive_end_time'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.drive.cfbd_id'], name='fk_drive_end_time_parent_row_id_drive'),
        Index('ix_drive_end_time_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    seconds = mapped_column('seconds', Integer, nullable=True)
    minutes = mapped_column('minutes', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('Drive', foreign_keys=[parent_row_id])


class DriveStartTime(Base):
    __tablename__ = 'drive_start_time'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.drive.cfbd_id'], name='fk_drive_start_time_parent_row_id_drive'),
        Index('ix_drive_start_time_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    seconds = mapped_column('seconds', Integer, nullable=True)
    minutes = mapped_column('minutes', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('Drive', foreign_keys=[parent_row_id])


class ExpandedTeamSrs(Base):
    __tablename__ = 'expanded_team_srs'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_expanded_team_srs_classification_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    division = mapped_column('division', Text, nullable=True)
    rating = mapped_column('rating', Double, nullable=False)
    ranking = mapped_column('ranking', Integer, nullable=True)
    classification = mapped_column('classification', Text, nullable=False)


class FieldErrors(Base):
    __tablename__ = 'field_errors'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)


class FieldGoalEp(Base):
    __tablename__ = 'field_goal_ep'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    yards_to_goal = mapped_column('yards_to_goal', Integer, nullable=False)
    distance = mapped_column('distance', Integer, nullable=False)
    expected_points = mapped_column('expected_points', Double, nullable=False)


class FreePreviewAnalysis(Base):
    __tablename__ = 'free_preview_analysis'
    __table_args__ = (
        ForeignKeyConstraint(['broadcasts_ref_id'], ['cfbd.preview_section_preview_broadcast_array.cfbd_id'], name='fk_free_preview_analysis_broadcasts_ref_id_preview_sec_bd48f979'),
        ForeignKeyConstraint(['odds_ref_id'], ['cfbd.preview_section_selected_odds.cfbd_id'], name='fk_free_preview_analysis_odds_ref_id_preview_section_s_4bf681c4'),
        ForeignKeyConstraint(['home_ref_id'], ['cfbd.free_preview_team.cfbd_id'], name='fk_free_preview_analysis_home_ref_id_free_preview_team'),
        ForeignKeyConstraint(['away_ref_id'], ['cfbd.free_preview_team.cfbd_id'], name='fk_free_preview_analysis_away_ref_id_free_preview_team'),
        ForeignKeyConstraint(['series_ref_id'], ['cfbd.preview_section_series_history.cfbd_id'], name='fk_free_preview_analysis_series_ref_id_preview_section_afa8f86f'),
        Index('ix_free_preview_analysis_broadcasts_ref_id', 'broadcasts_ref_id'),
        Index('ix_free_preview_analysis_odds_ref_id', 'odds_ref_id'),
        Index('ix_free_preview_analysis_home_ref_id', 'home_ref_id'),
        Index('ix_free_preview_analysis_away_ref_id', 'away_ref_id'),
        Index('ix_free_preview_analysis_series_ref_id', 'series_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    broadcasts_ref_id = mapped_column('broadcasts_ref_id', BigInteger, nullable=False)
    odds_ref_id = mapped_column('odds_ref_id', BigInteger, nullable=False)
    home_ref_id = mapped_column('home_ref_id', BigInteger, nullable=False)
    away_ref_id = mapped_column('away_ref_id', BigInteger, nullable=False)
    series_ref_id = mapped_column('series_ref_id', BigInteger, nullable=False)
    broadcasts = relationship('PreviewSectionPreviewBroadcastArray', foreign_keys=[broadcasts_ref_id])
    odds = relationship('PreviewSectionSelectedOdds', foreign_keys=[odds_ref_id])
    home = relationship('FreePreviewTeam', foreign_keys=[home_ref_id])
    away = relationship('FreePreviewTeam', foreign_keys=[away_ref_id])
    series = relationship('PreviewSectionSeriesHistory', foreign_keys=[series_ref_id])


class FreePreviewTeam(Base):
    __tablename__ = 'free_preview_team'
    __table_args__ = (
        ForeignKeyConstraint(['record_ref_id'], ['cfbd.preview_section_team_season_overview_at_record.cfbd_id'], name='fk_free_preview_team_record_ref_id_preview_section_tea_623cefe0'),
        ForeignKeyConstraint(['ratings_ref_id'], ['cfbd.preview_section_team_season_overview_at_ratings.cfbd_id'], name='fk_free_preview_team_ratings_ref_id_preview_section_te_18a53e5c'),
        ForeignKeyConstraint(['statistics_ref_id'], ['cfbd.preview_section_preview_team_statistics.cfbd_id'], name='fk_free_preview_team_statistics_ref_id_preview_section_74f5b71b'),
        ForeignKeyConstraint(['key_players_ref_id'], ['cfbd.preview_key_players.cfbd_id'], name='fk_free_preview_team_key_players_ref_id_preview_key_players'),
        ForeignKeyConstraint(['recent_results_ref_id'], ['cfbd.preview_section_recent_result_array.cfbd_id'], name='fk_free_preview_team_recent_results_ref_id_preview_sec_74ff5db7'),
        Index('ix_free_preview_team_record_ref_id', 'record_ref_id'),
        Index('ix_free_preview_team_ratings_ref_id', 'ratings_ref_id'),
        Index('ix_free_preview_team_statistics_ref_id', 'statistics_ref_id'),
        Index('ix_free_preview_team_key_players_ref_id', 'key_players_ref_id'),
        Index('ix_free_preview_team_recent_results_ref_id', 'recent_results_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    record_ref_id = mapped_column('record_ref_id', BigInteger, nullable=False)
    ratings_ref_id = mapped_column('ratings_ref_id', BigInteger, nullable=False)
    statistics_ref_id = mapped_column('statistics_ref_id', BigInteger, nullable=False)
    key_players_ref_id = mapped_column('key_players_ref_id', BigInteger, nullable=False)
    recent_results_ref_id = mapped_column('recent_results_ref_id', BigInteger, nullable=False)
    record = relationship('PreviewSectionTeamSeasonOverviewAtRecord', foreign_keys=[record_ref_id])
    ratings = relationship('PreviewSectionTeamSeasonOverviewAtRatings', foreign_keys=[ratings_ref_id])
    statistics = relationship('PreviewSectionPreviewTeamStatistics', foreign_keys=[statistics_ref_id])
    key_players = relationship('PreviewKeyPlayers', foreign_keys=[key_players_ref_id])
    recent_results = relationship('PreviewSectionRecentResultArray', foreign_keys=[recent_results_ref_id])


class Game(Base):
    __tablename__ = 'game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_game_season_type_enum'),
        CheckConstraint('"home_classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_game_home_classification_enum'),
        CheckConstraint('"away_classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_game_away_classification_enum'),
        ForeignKeyConstraint(['playoff_ref_id'], ['cfbd.game_playoff.cfbd_id'], name='fk_game_playoff_ref_id_game_playoff'),
        Index('ix_game_playoff_ref_id', 'playoff_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    start_time_tbd = mapped_column('start_time_tbd', Boolean, nullable=False)
    completed = mapped_column('completed', Boolean, nullable=False)
    neutral_site = mapped_column('neutral_site', Boolean, nullable=False)
    conference_game = mapped_column('conference_game', Boolean, nullable=False)
    attendance = mapped_column('attendance', Integer, nullable=True)
    venue_id = mapped_column('venue_id', Integer, nullable=True)
    venue = mapped_column('venue', Text, nullable=True)
    home_id = mapped_column('home_id', Integer, nullable=False)
    home_team = mapped_column('home_team', Text, nullable=False)
    home_conference = mapped_column('home_conference', Text, nullable=True)
    home_classification = mapped_column('home_classification', Text, nullable=True)
    home_points = mapped_column('home_points', Integer, nullable=True)
    home_postgame_win_probability = mapped_column('home_postgame_win_probability', Double, nullable=True)
    home_pregame_elo = mapped_column('home_pregame_elo', Integer, nullable=True)
    home_postgame_elo = mapped_column('home_postgame_elo', Integer, nullable=True)
    away_id = mapped_column('away_id', Integer, nullable=False)
    away_team = mapped_column('away_team', Text, nullable=False)
    away_conference = mapped_column('away_conference', Text, nullable=True)
    away_classification = mapped_column('away_classification', Text, nullable=True)
    away_points = mapped_column('away_points', Integer, nullable=True)
    away_postgame_win_probability = mapped_column('away_postgame_win_probability', Double, nullable=True)
    away_pregame_elo = mapped_column('away_pregame_elo', Integer, nullable=True)
    away_postgame_elo = mapped_column('away_postgame_elo', Integer, nullable=True)
    excitement_index = mapped_column('excitement_index', Double, nullable=True)
    highlights = mapped_column('highlights', Text, nullable=True)
    notes = mapped_column('notes', Text, nullable=True)
    playoff_ref_id = mapped_column('playoff_ref_id', BigInteger, nullable=True)
    playoff = relationship('GamePlayoff', foreign_keys=[playoff_ref_id])


class GameAwayLineScores(Base):
    __tablename__ = 'game_away_line_scores'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_game_away_line_scores_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game.cfbd_id'], name='fk_game_away_line_scores_parent_row_id_game'),
        Index('ix_game_away_line_scores_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('Game', foreign_keys=[parent_row_id])


class GameHavocStats(Base):
    __tablename__ = 'game_havoc_stats'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'allstar\', \'postseason\', \'preseason\', \'regular\', \'spring_postseason\', \'spring_regular\')', name='ck_game_havoc_stats_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    opponent = mapped_column('opponent', Text, nullable=False)
    opponent_conference = mapped_column('opponent_conference', Text, nullable=True)


class GameHavocStatsDefense(Base):
    __tablename__ = 'game_havoc_stats_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_havoc_stats.cfbd_id'], name='fk_game_havoc_stats_defense_parent_row_id_game_havoc_stats'),
        Index('ix_game_havoc_stats_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db_havoc_rate = mapped_column('db_havoc_rate', Double, nullable=False)
    front_seven_havoc_rate = mapped_column('front_seven_havoc_rate', Double, nullable=False)
    havoc_rate = mapped_column('havoc_rate', Double, nullable=False)
    db_havoc_events = mapped_column('db_havoc_events', Double, nullable=False)
    front_seven_havoc_events = mapped_column('front_seven_havoc_events', Double, nullable=False)
    total_havoc_events = mapped_column('total_havoc_events', Double, nullable=False)
    total_plays = mapped_column('total_plays', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('GameHavocStats', foreign_keys=[parent_row_id])


class GameHavocStatsOffense(Base):
    __tablename__ = 'game_havoc_stats_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_havoc_stats.cfbd_id'], name='fk_game_havoc_stats_offense_parent_row_id_game_havoc_stats'),
        Index('ix_game_havoc_stats_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db_havoc_rate = mapped_column('db_havoc_rate', Double, nullable=False)
    front_seven_havoc_rate = mapped_column('front_seven_havoc_rate', Double, nullable=False)
    havoc_rate = mapped_column('havoc_rate', Double, nullable=False)
    db_havoc_events = mapped_column('db_havoc_events', Double, nullable=False)
    front_seven_havoc_events = mapped_column('front_seven_havoc_events', Double, nullable=False)
    total_havoc_events = mapped_column('total_havoc_events', Double, nullable=False)
    total_plays = mapped_column('total_plays', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('GameHavocStats', foreign_keys=[parent_row_id])


class GameHomeLineScores(Base):
    __tablename__ = 'game_home_line_scores'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_game_home_line_scores_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game.cfbd_id'], name='fk_game_home_line_scores_parent_row_id_game'),
        Index('ix_game_home_line_scores_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('Game', foreign_keys=[parent_row_id])


class GameLine(Base):
    __tablename__ = 'game_line'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    provider = mapped_column('provider', Text, nullable=False)
    spread = mapped_column('spread', Double, nullable=True)
    formatted_spread = mapped_column('formatted_spread', Text, nullable=False)
    spread_open = mapped_column('spread_open', Double, nullable=True)
    over_under = mapped_column('over_under', Double, nullable=True)
    over_under_open = mapped_column('over_under_open', Double, nullable=True)
    home_moneyline = mapped_column('home_moneyline', Double, nullable=True)
    away_moneyline = mapped_column('away_moneyline', Double, nullable=True)


class GameMedia(Base):
    __tablename__ = 'game_media'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_game_media_season_type_enum'),
        CheckConstraint('"media_type" IN (\'tv\', \'radio\', \'web\', \'ppv\', \'mobile\')', name='ck_game_media_media_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    start_time = mapped_column('start_time', DateTime(timezone=True), nullable=False)
    is_start_time_tbd = mapped_column('is_start_time_tbd', Boolean, nullable=False)
    home_team = mapped_column('home_team', Text, nullable=False)
    home_conference = mapped_column('home_conference', Text, nullable=True)
    away_team = mapped_column('away_team', Text, nullable=False)
    away_conference = mapped_column('away_conference', Text, nullable=True)
    media_type = mapped_column('media_type', Text, nullable=False)
    outlet = mapped_column('outlet', Text, nullable=False)


class GamePlayerStatCategories(Base):
    __tablename__ = 'game_player_stat_categories'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    name = mapped_column('name', Text, nullable=False)


class GamePlayerStatPlayer(Base):
    __tablename__ = 'game_player_stat_player'
    __table_args__ = (
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_game_player_stat_player_id_player'),
        Index('ix_game_player_stat_player_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    stat = mapped_column('stat', Text, nullable=False)
    player = relationship('Player', foreign_keys=[id])


class GamePlayerStatTypes(Base):
    __tablename__ = 'game_player_stat_types'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    name = mapped_column('name', Text, nullable=False)


class GamePlayerStats(Base):
    __tablename__ = 'game_player_stats'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)


class GamePlayerStatsTeam(Base):
    __tablename__ = 'game_player_stats_team'
    __table_args__ = (
        CheckConstraint('"home_away" IN (\'home\', \'away\')', name='ck_game_player_stats_team_home_away_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    home_away = mapped_column('home_away', Text, nullable=False)
    points = mapped_column('points', Integer, nullable=True)


class GamePlayoff(Base):
    __tablename__ = 'game_playoff'
    __table_args__ = (
        CheckConstraint('"competition" IN (\'cfp\')', name='ck_game_playoff_competition_enum'),
        CheckConstraint('"round" IN (\'first_round\', \'quarterfinal\', \'semifinal\', \'championship\')', name='ck_game_playoff_round_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    competition = mapped_column('competition', Text, nullable=False)
    format = mapped_column('format', Text, nullable=False)
    round = mapped_column('round', Text, nullable=False)
    round_name = mapped_column('round_name', Text, nullable=False)
    bracket_slot = mapped_column('bracket_slot', Text, nullable=False)
    home_seed = mapped_column('home_seed', Integer, nullable=True)
    away_seed = mapped_column('away_seed', Integer, nullable=True)
    bowl_name = mapped_column('bowl_name', Text, nullable=True)


class GamePreview(Base):
    __tablename__ = 'game_preview'
    __table_args__ = (
        CheckConstraint('"availability" IN (\'pregame\', \'metadata_only\')', name='ck_game_preview_availability_enum'),
        CheckConstraint('"reason" IN (\'game_started\', \'game_completed\', \'kickoff_reached\', \'kickoff_unknown\', NULL)', name='ck_game_preview_reason_enum'),
        ForeignKeyConstraint(['game_ref_id'], ['cfbd.game_preview_metadata.cfbd_id'], name='fk_game_preview_game_ref_id_game_preview_metadata'),
        ForeignKeyConstraint(['analysis_ref_id'], ['cfbd.free_preview_analysis.cfbd_id'], name='fk_game_preview_analysis_ref_id_free_preview_analysis'),
        Index('ix_game_preview_game_ref_id', 'game_ref_id'),
        Index('ix_game_preview_analysis_ref_id', 'analysis_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    game_ref_id = mapped_column('game_ref_id', BigInteger, nullable=False)
    availability = mapped_column('availability', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    analysis_ref_id = mapped_column('analysis_ref_id', BigInteger, nullable=True)
    game = relationship('GamePreviewMetadata', foreign_keys=[game_ref_id])
    analysis = relationship('FreePreviewAnalysis', foreign_keys=[analysis_ref_id])


class GamePreviewError(Base):
    __tablename__ = 'game_preview_error'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    message = mapped_column('message', Text, nullable=False)


class GamePreviewMetadata(Base):
    __tablename__ = 'game_preview_metadata'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\', \'preseason\')', name='ck_game_preview_metadata_season_type_enum'),
        CheckConstraint('"status" IN (\'scheduled\', \'in_progress\', \'completed\')', name='ck_game_preview_metadata_status_enum'),
        ForeignKeyConstraint(['venue_ref_id'], ['cfbd.preview_venue.cfbd_id'], name='fk_game_preview_metadata_venue_ref_id_preview_venue'),
        ForeignKeyConstraint(['home_team_ref_id'], ['cfbd.preview_team_identity.cfbd_id'], name='fk_game_preview_metadata_home_team_ref_id_preview_team_identity'),
        ForeignKeyConstraint(['away_team_ref_id'], ['cfbd.preview_team_identity.cfbd_id'], name='fk_game_preview_metadata_away_team_ref_id_preview_team_identity'),
        ForeignKeyConstraint(['playoff_ref_id'], ['cfbd.game_playoff.cfbd_id'], name='fk_game_preview_metadata_playoff_ref_id_game_playoff'),
        Index('ix_game_preview_metadata_venue_ref_id', 'venue_ref_id'),
        Index('ix_game_preview_metadata_home_team_ref_id', 'home_team_ref_id'),
        Index('ix_game_preview_metadata_away_team_ref_id', 'away_team_ref_id'),
        Index('ix_game_preview_metadata_playoff_ref_id', 'playoff_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=True)
    start_time_tbd = mapped_column('start_time_tbd', Boolean, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    status_checked_at = mapped_column('status_checked_at', DateTime(timezone=True), nullable=False)
    neutral_site = mapped_column('neutral_site', Boolean, nullable=False)
    conference_game = mapped_column('conference_game', Boolean, nullable=True)
    venue_ref_id = mapped_column('venue_ref_id', BigInteger, nullable=True)
    home_team_ref_id = mapped_column('home_team_ref_id', BigInteger, nullable=False)
    away_team_ref_id = mapped_column('away_team_ref_id', BigInteger, nullable=False)
    playoff_ref_id = mapped_column('playoff_ref_id', BigInteger, nullable=True)
    venue = relationship('PreviewVenue', foreign_keys=[venue_ref_id])
    home_team = relationship('PreviewTeamIdentity', foreign_keys=[home_team_ref_id])
    away_team = relationship('PreviewTeamIdentity', foreign_keys=[away_team_ref_id])
    playoff = relationship('GamePlayoff', foreign_keys=[playoff_ref_id])


class GameSchedule(Base):
    __tablename__ = 'game_schedule'
    __table_args__ = (
        CheckConstraint('"selection" IN (\'active\', \'next\', \'explicit\', \'none\')', name='ck_game_schedule_selection_enum'),
        ForeignKeyConstraint(['window_ref_id'], ['cfbd.schedule_window.cfbd_id'], name='fk_game_schedule_window_ref_id_schedule_window'),
        ForeignKeyConstraint(['following_window_ref_id'], ['cfbd.schedule_window.cfbd_id'], name='fk_game_schedule_following_window_ref_id_schedule_window'),
        Index('ix_game_schedule_window_ref_id', 'window_ref_id'),
        Index('ix_game_schedule_following_window_ref_id', 'following_window_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    selection = mapped_column('selection', Text, nullable=False)
    window_ref_id = mapped_column('window_ref_id', BigInteger, nullable=True)
    following_window_ref_id = mapped_column('following_window_ref_id', BigInteger, nullable=True)
    window = relationship('ScheduleWindow', foreign_keys=[window_ref_id])
    following_window = relationship('ScheduleWindow', foreign_keys=[following_window_ref_id])


class GameScheduleFilters(Base):
    __tablename__ = 'game_schedule_filters'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\')', name='ck_game_schedule_filters_classification_enum'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_schedule.cfbd_id'], name='fk_game_schedule_filters_parent_row_id_game_schedule'),
        Index('ix_game_schedule_filters_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    conference = mapped_column('conference', Text, nullable=True)
    classification = mapped_column('classification', Text, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('GameSchedule', foreign_keys=[parent_row_id])


class GameTeamStats(Base):
    __tablename__ = 'game_team_stats'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)


class GameTeamStatsTeam(Base):
    __tablename__ = 'game_team_stats_team'
    __table_args__ = (
        CheckConstraint('"home_away" IN (\'home\', \'away\')', name='ck_game_team_stats_team_home_away_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    home_away = mapped_column('home_away', Text, nullable=False)
    points = mapped_column('points', Integer, nullable=True)


class GameTeamStatsTeamStat(Base):
    __tablename__ = 'game_team_stats_team_stat'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    category = mapped_column('category', Text, nullable=False)
    stat = mapped_column('stat', Text, nullable=False)


class GameWeather(Base):
    __tablename__ = 'game_weather'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_game_weather_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    start_time = mapped_column('start_time', DateTime(timezone=True), nullable=False)
    game_indoors = mapped_column('game_indoors', Boolean, nullable=False)
    home_team = mapped_column('home_team', Text, nullable=False)
    home_conference = mapped_column('home_conference', Text, nullable=True)
    away_team = mapped_column('away_team', Text, nullable=False)
    away_conference = mapped_column('away_conference', Text, nullable=True)
    venue_id = mapped_column('venue_id', Integer, nullable=False)
    venue = mapped_column('venue', Text, nullable=False)
    temperature = mapped_column('temperature', Double, nullable=True)
    dew_point = mapped_column('dew_point', Double, nullable=True)
    humidity = mapped_column('humidity', Double, nullable=True)
    precipitation = mapped_column('precipitation', Double, nullable=True)
    snowfall = mapped_column('snowfall', Double, nullable=True)
    wind_direction = mapped_column('wind_direction', Double, nullable=True)
    wind_speed = mapped_column('wind_speed', Double, nullable=True)
    pressure = mapped_column('pressure', Double, nullable=True)
    weather_condition_code = mapped_column('weather_condition_code', Double, nullable=True)
    weather_condition = mapped_column('weather_condition', Text, nullable=True)


class KickerPaar(Base):
    __tablename__ = 'kicker_paar'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_kicker_paar_athlete_id_player'),
        Index('ix_kicker_paar_athlete_id', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    athlete_name = mapped_column('athlete_name', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    paar = mapped_column('paar', Double, nullable=False)
    attempts = mapped_column('attempts', Integer, nullable=False)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class LinkAdvancedBoxScorePlayersPassing(Base):
    __tablename__ = 'link_advanced_box_score_players_passing'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_players_passing_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_players.cfbd_id'], name='fk_link_advanced_box_score_players_passing_parent_row__b486ff42'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.player_passing_game.cfbd_id'], name='fk_link_advanced_box_score_players_passing_target_row__331ef2a2'),
        Index('ix_link_advanced_box_score_players_passing_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_players_passing_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScorePlayers', foreign_keys=[parent_row_id])
    target = relationship('PlayerPassingGame', foreign_keys=[target_row_id])


class LinkAdvancedBoxScorePlayersPpa(Base):
    __tablename__ = 'link_advanced_box_score_players_ppa'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_players_ppa_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_players.cfbd_id'], name='fk_link_advanced_box_score_players_ppa_parent_row_id_a_0d6fb5c9'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.player_ppa.cfbd_id'], name='fk_link_advanced_box_score_players_ppa_target_row_id_player_ppa'),
        Index('ix_link_advanced_box_score_players_ppa_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_players_ppa_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScorePlayers', foreign_keys=[parent_row_id])
    target = relationship('PlayerPpa', foreign_keys=[target_row_id])


class LinkAdvancedBoxScorePlayersRushing(Base):
    __tablename__ = 'link_advanced_box_score_players_rushing'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_players_rushing_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_players.cfbd_id'], name='fk_link_advanced_box_score_players_rushing_parent_row__363bf9d8'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.player_rushing_game.cfbd_id'], name='fk_link_advanced_box_score_players_rushing_target_row__e0e613e0'),
        Index('ix_link_advanced_box_score_players_rushing_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_players_rushing_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScorePlayers', foreign_keys=[parent_row_id])
    target = relationship('PlayerRushingGame', foreign_keys=[target_row_id])


class LinkAdvancedBoxScorePlayersUsage(Base):
    __tablename__ = 'link_advanced_box_score_players_usage'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_players_usage_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_players.cfbd_id'], name='fk_link_advanced_box_score_players_usage_parent_row_id_3d7c3373'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.player_game_usage.cfbd_id'], name='fk_link_advanced_box_score_players_usage_target_row_id_83a6fa19'),
        Index('ix_link_advanced_box_score_players_usage_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_players_usage_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScorePlayers', foreign_keys=[parent_row_id])
    target = relationship('PlayerGameUsage', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsCumulativePpa(Base):
    __tablename__ = 'link_advanced_box_score_teams_cumulative_ppa'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_cumulative_ppa_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_cumulative_ppa_parent_910a3ad4'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_ppa.cfbd_id'], name='fk_link_advanced_box_score_teams_cumulative_ppa_target_37a2e511'),
        Index('ix_link_advanced_box_score_teams_cumulative_ppa_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_cumulative_ppa_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamPpa', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsExplosiveness(Base):
    __tablename__ = 'link_advanced_box_score_teams_explosiveness'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_explosiveness_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_explosiveness_parent__1749c188'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_explosiveness.cfbd_id'], name='fk_link_advanced_box_score_teams_explosiveness_target__30e30a3d'),
        Index('ix_link_advanced_box_score_teams_explosiveness_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_explosiveness_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamExplosiveness', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsFieldPosition(Base):
    __tablename__ = 'link_advanced_box_score_teams_field_position'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_field_position_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_field_position_parent_c9f26dd2'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_field_position.cfbd_id'], name='fk_link_advanced_box_score_teams_field_position_target_fe28a4a5'),
        Index('ix_link_advanced_box_score_teams_field_position_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_field_position_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamFieldPosition', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsHavoc(Base):
    __tablename__ = 'link_advanced_box_score_teams_havoc'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_havoc_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_havoc_parent_row_id_a_04ff94d7'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_havoc.cfbd_id'], name='fk_link_advanced_box_score_teams_havoc_target_row_id_team_havoc'),
        Index('ix_link_advanced_box_score_teams_havoc_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_havoc_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamHavoc', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsPassing(Base):
    __tablename__ = 'link_advanced_box_score_teams_passing'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_passing_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_passing_parent_row_id_5bf93301'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_passing_game.cfbd_id'], name='fk_link_advanced_box_score_teams_passing_target_row_id_621624ef'),
        Index('ix_link_advanced_box_score_teams_passing_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_passing_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamPassingGame', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsPpa(Base):
    __tablename__ = 'link_advanced_box_score_teams_ppa'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_ppa_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_ppa_parent_row_id_adv_4589ebcb'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_ppa.cfbd_id'], name='fk_link_advanced_box_score_teams_ppa_target_row_id_team_ppa'),
        Index('ix_link_advanced_box_score_teams_ppa_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_ppa_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamPpa', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsRushing(Base):
    __tablename__ = 'link_advanced_box_score_teams_rushing'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_rushing_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_rushing_parent_row_id_5cffdcf4'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_rushing_stats.cfbd_id'], name='fk_link_advanced_box_score_teams_rushing_target_row_id_6de7599a'),
        Index('ix_link_advanced_box_score_teams_rushing_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_rushing_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamRushingStats', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsRushingAdvanced(Base):
    __tablename__ = 'link_advanced_box_score_teams_rushing_advanced'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_rushing_advanced_pare_08d73101'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_rushing_advanced_pare_88aa3c7a'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_rushing_game.cfbd_id'], name='fk_link_advanced_box_score_teams_rushing_advanced_targ_d4ed09a7'),
        Index('ix_link_advanced_box_score_teams_rushing_advanced_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_rushing_advanced_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamRushingGame', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsScoringOpportunities(Base):
    __tablename__ = 'link_advanced_box_score_teams_scoring_opportunities'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_scoring_opportunities_2199060e'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_scoring_opportunities_fe9202d7'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_scoring_opportunities.cfbd_id'], name='fk_link_advanced_box_score_teams_scoring_opportunities_ea571cd0'),
        Index('ix_link_advanced_box_score_teams_scoring_opportunities_db1b6683', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_scoring_opportunities_1d30074e', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamScoringOpportunities', foreign_keys=[target_row_id])


class LinkAdvancedBoxScoreTeamsSuccessRates(Base):
    __tablename__ = 'link_advanced_box_score_teams_success_rates'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_advanced_box_score_teams_success_rates_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.advanced_box_score_teams.cfbd_id'], name='fk_link_advanced_box_score_teams_success_rates_parent__80bfe4e8'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_success_rates.cfbd_id'], name='fk_link_advanced_box_score_teams_success_rates_target__47f0470b'),
        Index('ix_link_advanced_box_score_teams_success_rates_parent_row_id', 'parent_row_id'),
        Index('ix_link_advanced_box_score_teams_success_rates_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('AdvancedBoxScoreTeams', foreign_keys=[parent_row_id])
    target = relationship('TeamSuccessRates', foreign_keys=[target_row_id])


class LinkBettingGameLines(Base):
    __tablename__ = 'link_betting_game_lines'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_betting_game_lines_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.betting_game.cfbd_id'], name='fk_link_betting_game_lines_parent_row_id_betting_game'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.game_line.cfbd_id'], name='fk_link_betting_game_lines_target_row_id_game_line'),
        Index('ix_link_betting_game_lines_parent_row_id', 'parent_row_id'),
        Index('ix_link_betting_game_lines_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('BettingGame', foreign_keys=[parent_row_id])
    target = relationship('GameLine', foreign_keys=[target_row_id])


class LinkCfpPlayoffParticipants(Base):
    __tablename__ = 'link_cfp_playoff_participants'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_cfp_playoff_participants_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.cfp_playoff.cfbd_id'], name='fk_link_cfp_playoff_participants_parent_row_id_cfp_playoff'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.playoff_participant.cfbd_id'], name='fk_link_cfp_playoff_participants_target_row_id_playoff_2b830a49'),
        Index('ix_link_cfp_playoff_participants_parent_row_id', 'parent_row_id'),
        Index('ix_link_cfp_playoff_participants_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('CfpPlayoff', foreign_keys=[parent_row_id])
    target = relationship('PlayoffParticipant', foreign_keys=[target_row_id])


class LinkCfpPlayoffRounds(Base):
    __tablename__ = 'link_cfp_playoff_rounds'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_cfp_playoff_rounds_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.cfp_playoff.cfbd_id'], name='fk_link_cfp_playoff_rounds_parent_row_id_cfp_playoff'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.playoff_round_record.cfbd_id'], name='fk_link_cfp_playoff_rounds_target_row_id_playoff_round_record'),
        Index('ix_link_cfp_playoff_rounds_parent_row_id', 'parent_row_id'),
        Index('ix_link_cfp_playoff_rounds_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('CfpPlayoff', foreign_keys=[parent_row_id])
    target = relationship('PlayoffRoundRecord', foreign_keys=[target_row_id])


class LinkCoachSeasons(Base):
    __tablename__ = 'link_coach_seasons'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_coach_seasons_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.coach.cfbd_id'], name='fk_link_coach_seasons_parent_row_id_coach'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.coach_season.cfbd_id'], name='fk_link_coach_seasons_target_row_id_coach_season'),
        Index('ix_link_coach_seasons_parent_row_id', 'parent_row_id'),
        Index('ix_link_coach_seasons_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('Coach', foreign_keys=[parent_row_id])
    target = relationship('CoachSeason', foreign_keys=[target_row_id])


class LinkGamePlayerStatCategoriesTypes(Base):
    __tablename__ = 'link_game_player_stat_categories_types'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_game_player_stat_categories_types_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_player_stat_categories.cfbd_id'], name='fk_link_game_player_stat_categories_types_parent_row_i_9fa5a891'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.game_player_stat_types.cfbd_id'], name='fk_link_game_player_stat_categories_types_target_row_i_38d2ea15'),
        Index('ix_link_game_player_stat_categories_types_parent_row_id', 'parent_row_id'),
        Index('ix_link_game_player_stat_categories_types_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('GamePlayerStatCategories', foreign_keys=[parent_row_id])
    target = relationship('GamePlayerStatTypes', foreign_keys=[target_row_id])


class LinkGamePlayerStatTypesAthletes(Base):
    __tablename__ = 'link_game_player_stat_types_athletes'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_game_player_stat_types_athletes_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_player_stat_types.cfbd_id'], name='fk_link_game_player_stat_types_athletes_parent_row_id__9c8b4394'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.game_player_stat_player.cfbd_id'], name='fk_link_game_player_stat_types_athletes_target_row_id__b5ee1e36'),
        Index('ix_link_game_player_stat_types_athletes_parent_row_id', 'parent_row_id'),
        Index('ix_link_game_player_stat_types_athletes_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('GamePlayerStatTypes', foreign_keys=[parent_row_id])
    target = relationship('GamePlayerStatPlayer', foreign_keys=[target_row_id])


class LinkGamePlayerStatsTeamCategories(Base):
    __tablename__ = 'link_game_player_stats_team_categories'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_game_player_stats_team_categories_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_player_stats_team.cfbd_id'], name='fk_link_game_player_stats_team_categories_parent_row_i_d451e2d2'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.game_player_stat_categories.cfbd_id'], name='fk_link_game_player_stats_team_categories_target_row_i_48d7c875'),
        Index('ix_link_game_player_stats_team_categories_parent_row_id', 'parent_row_id'),
        Index('ix_link_game_player_stats_team_categories_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('GamePlayerStatsTeam', foreign_keys=[parent_row_id])
    target = relationship('GamePlayerStatCategories', foreign_keys=[target_row_id])


class LinkGamePlayerStatsTeams(Base):
    __tablename__ = 'link_game_player_stats_teams'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_game_player_stats_teams_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_player_stats.cfbd_id'], name='fk_link_game_player_stats_teams_parent_row_id_game_player_stats'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.game_player_stats_team.cfbd_id'], name='fk_link_game_player_stats_teams_target_row_id_game_pla_1a8c21b0'),
        Index('ix_link_game_player_stats_teams_parent_row_id', 'parent_row_id'),
        Index('ix_link_game_player_stats_teams_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('GamePlayerStats', foreign_keys=[parent_row_id])
    target = relationship('GamePlayerStatsTeam', foreign_keys=[target_row_id])


class LinkGameScheduleGames(Base):
    __tablename__ = 'link_game_schedule_games'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_game_schedule_games_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_schedule.cfbd_id'], name='fk_link_game_schedule_games_parent_row_id_game_schedule'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.schedule_game.cfbd_id'], name='fk_link_game_schedule_games_target_row_id_schedule_game'),
        Index('ix_link_game_schedule_games_parent_row_id', 'parent_row_id'),
        Index('ix_link_game_schedule_games_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('GameSchedule', foreign_keys=[parent_row_id])
    target = relationship('ScheduleGame', foreign_keys=[target_row_id])


class LinkGameTeamStatsTeamStats(Base):
    __tablename__ = 'link_game_team_stats_team_stats'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_game_team_stats_team_stats_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_team_stats_team.cfbd_id'], name='fk_link_game_team_stats_team_stats_parent_row_id_game__3b9e0597'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.game_team_stats_team_stat.cfbd_id'], name='fk_link_game_team_stats_team_stats_target_row_id_game__fe6485bf'),
        Index('ix_link_game_team_stats_team_stats_parent_row_id', 'parent_row_id'),
        Index('ix_link_game_team_stats_team_stats_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('GameTeamStatsTeam', foreign_keys=[parent_row_id])
    target = relationship('GameTeamStatsTeamStat', foreign_keys=[target_row_id])


class LinkGameTeamStatsTeams(Base):
    __tablename__ = 'link_game_team_stats_teams'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_game_team_stats_teams_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.game_team_stats.cfbd_id'], name='fk_link_game_team_stats_teams_parent_row_id_game_team_stats'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.game_team_stats_team.cfbd_id'], name='fk_link_game_team_stats_teams_target_row_id_game_team__3c20ffaf'),
        Index('ix_link_game_team_stats_teams_parent_row_id', 'parent_row_id'),
        Index('ix_link_game_team_stats_teams_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('GameTeamStats', foreign_keys=[parent_row_id])
    target = relationship('GameTeamStatsTeam', foreign_keys=[target_row_id])


class LinkLiveGameDrivePlays(Base):
    __tablename__ = 'link_live_game_drive_plays'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_live_game_drive_plays_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.live_game_drive.cfbd_id'], name='fk_link_live_game_drive_plays_parent_row_id_live_game_drive'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.live_game_play.cfbd_id'], name='fk_link_live_game_drive_plays_target_row_id_live_game_play'),
        Index('ix_link_live_game_drive_plays_parent_row_id', 'parent_row_id'),
        Index('ix_link_live_game_drive_plays_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('LiveGameDrive', foreign_keys=[parent_row_id])
    target = relationship('LiveGamePlay', foreign_keys=[target_row_id])


class LinkLiveGameDrives(Base):
    __tablename__ = 'link_live_game_drives'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_live_game_drives_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.live_game.cfbd_id'], name='fk_link_live_game_drives_parent_row_id_live_game'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.live_game_drive.cfbd_id'], name='fk_link_live_game_drives_target_row_id_live_game_drive'),
        Index('ix_link_live_game_drives_parent_row_id', 'parent_row_id'),
        Index('ix_link_live_game_drives_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('LiveGame', foreign_keys=[parent_row_id])
    target = relationship('LiveGameDrive', foreign_keys=[target_row_id])


class LinkLiveGameTeams(Base):
    __tablename__ = 'link_live_game_teams'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_live_game_teams_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.live_game.cfbd_id'], name='fk_link_live_game_teams_parent_row_id_live_game'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.live_game_team.cfbd_id'], name='fk_link_live_game_teams_target_row_id_live_game_team'),
        Index('ix_link_live_game_teams_parent_row_id', 'parent_row_id'),
        Index('ix_link_live_game_teams_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('LiveGame', foreign_keys=[parent_row_id])
    target = relationship('LiveGameTeam', foreign_keys=[target_row_id])


class LinkMatchupGames(Base):
    __tablename__ = 'link_matchup_games'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_matchup_games_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.matchup.cfbd_id'], name='fk_link_matchup_games_parent_row_id_matchup'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.matchup_game.cfbd_id'], name='fk_link_matchup_games_target_row_id_matchup_game'),
        Index('ix_link_matchup_games_parent_row_id', 'parent_row_id'),
        Index('ix_link_matchup_games_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('Matchup', foreign_keys=[parent_row_id])
    target = relationship('MatchupGame', foreign_keys=[target_row_id])


class LinkPlayerSearchResultTeamStints(Base):
    __tablename__ = 'link_player_search_result_team_stints'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_player_search_result_team_stints_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_search_result.cfbd_id'], name='fk_link_player_search_result_team_stints_parent_row_id_392ba39d'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.player_search_team_stint.cfbd_id'], name='fk_link_player_search_result_team_stints_target_row_id_0d522757'),
        Index('ix_link_player_search_result_team_stints_parent_row_id', 'parent_row_id'),
        Index('ix_link_player_search_result_team_stints_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSearchResult', foreign_keys=[parent_row_id])
    target = relationship('PlayerSearchTeamStint', foreign_keys=[target_row_id])


class LinkPlayerSeasonOverviewBoxScoreStatsCategories(Base):
    __tablename__ = 'link_player_season_overview_box_score_stats_categories'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_player_season_overview_box_score_stats_categor_5eb96e4b'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_overview_box_score_stats.cfbd_id'], name='fk_link_player_season_overview_box_score_stats_categor_ddc2849f'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.player_season_overview_category.cfbd_id'], name='fk_link_player_season_overview_box_score_stats_categor_d7fcaea9'),
        Index('ix_link_player_season_overview_box_score_stats_categor_597e9c32', 'parent_row_id'),
        Index('ix_link_player_season_overview_box_score_stats_categor_f5d6989b', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonOverviewBoxScoreStats', foreign_keys=[parent_row_id])
    target = relationship('PlayerSeasonOverviewCategory', foreign_keys=[target_row_id])


class LinkPlayerSeasonOverviewCategoryStats(Base):
    __tablename__ = 'link_player_season_overview_category_stats'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_player_season_overview_category_stats_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_overview_category.cfbd_id'], name='fk_link_player_season_overview_category_stats_parent_r_445dcb09'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.player_season_overview_stat.cfbd_id'], name='fk_link_player_season_overview_category_stats_target_r_507803a5'),
        Index('ix_link_player_season_overview_category_stats_parent_row_id', 'parent_row_id'),
        Index('ix_link_player_season_overview_category_stats_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonOverviewCategory', foreign_keys=[parent_row_id])
    target = relationship('PlayerSeasonOverviewStat', foreign_keys=[target_row_id])


class LinkPlayoffMatchupSlots(Base):
    __tablename__ = 'link_playoff_matchup_slots'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_playoff_matchup_slots_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.playoff_matchup.cfbd_id'], name='fk_link_playoff_matchup_slots_parent_row_id_playoff_matchup'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.playoff_matchup_slot.cfbd_id'], name='fk_link_playoff_matchup_slots_target_row_id_playoff_ma_63ad6cfd'),
        Index('ix_link_playoff_matchup_slots_parent_row_id', 'parent_row_id'),
        Index('ix_link_playoff_matchup_slots_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PlayoffMatchup', foreign_keys=[parent_row_id])
    target = relationship('PlayoffMatchupSlot', foreign_keys=[target_row_id])


class LinkPlayoffRoundRecordMatchups(Base):
    __tablename__ = 'link_playoff_round_record_matchups'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_playoff_round_record_matchups_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.playoff_round_record.cfbd_id'], name='fk_link_playoff_round_record_matchups_parent_row_id_pl_e54baee0'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.playoff_matchup.cfbd_id'], name='fk_link_playoff_round_record_matchups_target_row_id_pl_f724193e'),
        Index('ix_link_playoff_round_record_matchups_parent_row_id', 'parent_row_id'),
        Index('ix_link_playoff_round_record_matchups_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PlayoffRoundRecord', foreign_keys=[parent_row_id])
    target = relationship('PlayoffMatchup', foreign_keys=[target_row_id])


class LinkPollRanks(Base):
    __tablename__ = 'link_poll_ranks'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_poll_ranks_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.poll.cfbd_id'], name='fk_link_poll_ranks_parent_row_id_poll'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.poll_rank.cfbd_id'], name='fk_link_poll_ranks_target_row_id_poll_rank'),
        Index('ix_link_poll_ranks_parent_row_id', 'parent_row_id'),
        Index('ix_link_poll_ranks_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('Poll', foreign_keys=[parent_row_id])
    target = relationship('PollRank', foreign_keys=[target_row_id])


class LinkPollWeekPolls(Base):
    __tablename__ = 'link_poll_week_polls'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_poll_week_polls_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.poll_week.cfbd_id'], name='fk_link_poll_week_polls_parent_row_id_poll_week'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.poll.cfbd_id'], name='fk_link_poll_week_polls_target_row_id_poll'),
        Index('ix_link_poll_week_polls_parent_row_id', 'parent_row_id'),
        Index('ix_link_poll_week_polls_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PollWeek', foreign_keys=[parent_row_id])
    target = relationship('Poll', foreign_keys=[target_row_id])


class LinkPreviewSectionPreviewBroadcastArrayData(Base):
    __tablename__ = 'link_preview_section_preview_broadcast_array_data'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_preview_section_preview_broadcast_array_data_p_5320035b'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_preview_broadcast_array.cfbd_id'], name='fk_link_preview_section_preview_broadcast_array_data_p_3ef8f399'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.preview_broadcast.cfbd_id'], name='fk_link_preview_section_preview_broadcast_array_data_t_5bdbc75e'),
        Index('ix_link_preview_section_preview_broadcast_array_data_p_bb3840cb', 'parent_row_id'),
        Index('ix_link_preview_section_preview_broadcast_array_data_t_983e83b2', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionPreviewBroadcastArray', foreign_keys=[parent_row_id])
    target = relationship('PreviewBroadcast', foreign_keys=[target_row_id])


class LinkPreviewSectionPreviewKeyPlayerArrayData(Base):
    __tablename__ = 'link_preview_section_preview_key_player_array_data'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_preview_section_preview_key_player_array_data__0657496e'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_preview_key_player_array.cfbd_id'], name='fk_link_preview_section_preview_key_player_array_data__a62363de'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.preview_key_player.cfbd_id'], name='fk_link_preview_section_preview_key_player_array_data__5e73af8b'),
        Index('ix_link_preview_section_preview_key_player_array_data__4166c6ab', 'parent_row_id'),
        Index('ix_link_preview_section_preview_key_player_array_data__99543738', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionPreviewKeyPlayerArray', foreign_keys=[parent_row_id])
    target = relationship('PreviewKeyPlayer', foreign_keys=[target_row_id])


class LinkPreviewSectionPreviewKickerPaarArrayData(Base):
    __tablename__ = 'link_preview_section_preview_kicker_paar_array_data'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_preview_section_preview_kicker_paar_array_data_0000055f'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_preview_kicker_paar_array.cfbd_id'], name='fk_link_preview_section_preview_kicker_paar_array_data_71038621'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.preview_kicker_paar.cfbd_id'], name='fk_link_preview_section_preview_kicker_paar_array_data_3a5a4218'),
        Index('ix_link_preview_section_preview_kicker_paar_array_data_202e9aab', 'parent_row_id'),
        Index('ix_link_preview_section_preview_kicker_paar_array_data_4261b360', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionPreviewKickerPaarArray', foreign_keys=[parent_row_id])
    target = relationship('PreviewKickerPaar', foreign_keys=[target_row_id])


class LinkPreviewSectionPreviewPlayerWepaArrayData(Base):
    __tablename__ = 'link_preview_section_preview_player_wepa_array_data'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_preview_section_preview_player_wepa_array_data_d3781c32'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_preview_player_wepa_array.cfbd_id'], name='fk_link_preview_section_preview_player_wepa_array_data_69584d07'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.preview_player_wepa.cfbd_id'], name='fk_link_preview_section_preview_player_wepa_array_data_f99cac73'),
        Index('ix_link_preview_section_preview_player_wepa_array_data_959d26fa', 'parent_row_id'),
        Index('ix_link_preview_section_preview_player_wepa_array_data_92812873', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionPreviewPlayerWepaArray', foreign_keys=[parent_row_id])
    target = relationship('PreviewPlayerWepa', foreign_keys=[target_row_id])


class LinkPreviewSectionRecentResultArrayData(Base):
    __tablename__ = 'link_preview_section_recent_result_array_data'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_preview_section_recent_result_array_data_paren_d831e63a'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_recent_result_array.cfbd_id'], name='fk_link_preview_section_recent_result_array_data_paren_107e47db'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.recent_result.cfbd_id'], name='fk_link_preview_section_recent_result_array_data_targe_276ec3fd'),
        Index('ix_link_preview_section_recent_result_array_data_parent_row_id', 'parent_row_id'),
        Index('ix_link_preview_section_recent_result_array_data_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionRecentResultArray', foreign_keys=[parent_row_id])
    target = relationship('RecentResult', foreign_keys=[target_row_id])


class LinkSeriesHistoryRecentMeetings(Base):
    __tablename__ = 'link_series_history_recent_meetings'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_series_history_recent_meetings_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.series_history.cfbd_id'], name='fk_link_series_history_recent_meetings_parent_row_id_s_c290bf67'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.series_meeting.cfbd_id'], name='fk_link_series_history_recent_meetings_target_row_id_s_5d0b8b73'),
        Index('ix_link_series_history_recent_meetings_parent_row_id', 'parent_row_id'),
        Index('ix_link_series_history_recent_meetings_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('SeriesHistory', foreign_keys=[parent_row_id])
    target = relationship('SeriesMeeting', foreign_keys=[target_row_id])


class LinkTeamSeasonOverviewPlayersPpa(Base):
    __tablename__ = 'link_team_season_overview_players_ppa'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_team_season_overview_players_ppa_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview_players.cfbd_id'], name='fk_link_team_season_overview_players_ppa_parent_row_id_14ee5ba0'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_season_player_ppa.cfbd_id'], name='fk_link_team_season_overview_players_ppa_target_row_id_e298d7da'),
        Index('ix_link_team_season_overview_players_ppa_parent_row_id', 'parent_row_id'),
        Index('ix_link_team_season_overview_players_ppa_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverviewPlayers', foreign_keys=[parent_row_id])
    target = relationship('TeamSeasonPlayerPpa', foreign_keys=[target_row_id])


class LinkTeamSeasonOverviewPlayersUsage(Base):
    __tablename__ = 'link_team_season_overview_players_usage'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_team_season_overview_players_usage_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview_players.cfbd_id'], name='fk_link_team_season_overview_players_usage_parent_row__ab27cd8b'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.team_season_player_usage.cfbd_id'], name='fk_link_team_season_overview_players_usage_target_row__8c41d5a2'),
        Index('ix_link_team_season_overview_players_usage_parent_row_id', 'parent_row_id'),
        Index('ix_link_team_season_overview_players_usage_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverviewPlayers', foreign_keys=[parent_row_id])
    target = relationship('TeamSeasonPlayerUsage', foreign_keys=[target_row_id])


class LinkUserUsageRecentRequests(Base):
    __tablename__ = 'link_user_usage_recent_requests'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_user_usage_recent_requests_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.user_usage.cfbd_id'], name='fk_link_user_usage_recent_requests_parent_row_id_user_usage'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.user_usage_recent_request.cfbd_id'], name='fk_link_user_usage_recent_requests_target_row_id_user__96f57555'),
        Index('ix_link_user_usage_recent_requests_parent_row_id', 'parent_row_id'),
        Index('ix_link_user_usage_recent_requests_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('UserUsage', foreign_keys=[parent_row_id])
    target = relationship('UserUsageRecentRequest', foreign_keys=[target_row_id])


class LinkUserUsageTopEndpoints(Base):
    __tablename__ = 'link_user_usage_top_endpoints'
    __table_args__ = (
        PrimaryKeyConstraint('parent_row_id', 'collection_position', name='pk_link_user_usage_top_endpoints_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.user_usage.cfbd_id'], name='fk_link_user_usage_top_endpoints_parent_row_id_user_usage'),
        ForeignKeyConstraint(['target_row_id'], ['cfbd.user_usage_endpoint.cfbd_id'], name='fk_link_user_usage_top_endpoints_target_row_id_user_us_de3111b0'),
        Index('ix_link_user_usage_top_endpoints_parent_row_id', 'parent_row_id'),
        Index('ix_link_user_usage_top_endpoints_target_row_id', 'target_row_id'),
        {'schema': 'cfbd'},
    )
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    target_row_id = mapped_column('target_row_id', BigInteger, nullable=False)
    parent = relationship('UserUsage', foreign_keys=[parent_row_id])
    target = relationship('UserUsageEndpoint', foreign_keys=[target_row_id])


class LiveGame(Base):
    __tablename__ = 'live_game'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    status = mapped_column('status', Text, nullable=False)
    period = mapped_column('period', Integer, nullable=True)
    clock = mapped_column('clock', Text, nullable=False)
    possession = mapped_column('possession', Text, nullable=False)
    down = mapped_column('down', Integer, nullable=True)
    distance = mapped_column('distance', Integer, nullable=True)
    yards_to_goal = mapped_column('yards_to_goal', Integer, nullable=True)


class LiveGameDrive(Base):
    __tablename__ = 'live_game_drive'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Text, nullable=False)
    offense_id = mapped_column('offense_id', Integer, nullable=False)
    offense = mapped_column('offense', Text, nullable=False)
    defense_id = mapped_column('defense_id', Integer, nullable=False)
    defense = mapped_column('defense', Text, nullable=False)
    play_count = mapped_column('play_count', Integer, nullable=False)
    yards = mapped_column('yards', Integer, nullable=False)
    start_period = mapped_column('start_period', Integer, nullable=False)
    start_clock = mapped_column('start_clock', Text, nullable=True)
    start_yards_to_goal = mapped_column('start_yards_to_goal', Integer, nullable=False)
    end_period = mapped_column('end_period', Integer, nullable=True)
    end_clock = mapped_column('end_clock', Text, nullable=True)
    end_yards_to_goal = mapped_column('end_yards_to_goal', Integer, nullable=True)
    duration = mapped_column('duration', Text, nullable=True)
    scoring_opportunity = mapped_column('scoring_opportunity', Boolean, nullable=False)
    result = mapped_column('result', Text, nullable=False)
    points_gained = mapped_column('points_gained', Integer, nullable=False)


class LiveGamePlay(Base):
    __tablename__ = 'live_game_play'
    __table_args__ = (
        CheckConstraint('"rush_pass" IN (\'rush\', \'pass\', \'other\')', name='ck_live_game_play_rush_pass_enum'),
        CheckConstraint('"down_type" IN (\'passing\', \'standard\')', name='ck_live_game_play_down_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Text, nullable=False)
    home_score = mapped_column('home_score', Integer, nullable=False)
    away_score = mapped_column('away_score', Integer, nullable=False)
    period = mapped_column('period', Integer, nullable=False)
    clock = mapped_column('clock', Text, nullable=False)
    wall_clock = mapped_column('wall_clock', DateTime(timezone=True), nullable=False)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    down = mapped_column('down', Integer, nullable=False)
    distance = mapped_column('distance', Integer, nullable=False)
    yards_to_goal = mapped_column('yards_to_goal', Integer, nullable=False)
    yards_gained = mapped_column('yards_gained', Integer, nullable=False)
    play_type_id = mapped_column('play_type_id', Integer, nullable=False)
    play_type = mapped_column('play_type', Text, nullable=False)
    epa = mapped_column('epa', Double, nullable=True)
    garbage_time = mapped_column('garbage_time', Boolean, nullable=False)
    success = mapped_column('success', Boolean, nullable=False)
    rush_pass = mapped_column('rush_pass', Text, nullable=False)
    down_type = mapped_column('down_type', Text, nullable=False)
    play_text = mapped_column('play_text', Text, nullable=False)


class LiveGameTeam(Base):
    __tablename__ = 'live_game_team'
    __table_args__ = (
        CheckConstraint('"home_away" IN (\'home\', \'away\')', name='ck_live_game_team_home_away_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    home_away = mapped_column('home_away', Text, nullable=False)
    points = mapped_column('points', Integer, nullable=False)
    drives = mapped_column('drives', Integer, nullable=False)
    scoring_opportunities = mapped_column('scoring_opportunities', Integer, nullable=False)
    points_per_opportunity = mapped_column('points_per_opportunity', Double, nullable=False)
    average_start_yard_line = mapped_column('average_start_yard_line', Double, nullable=True)
    plays = mapped_column('plays', Integer, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    line_yards_per_rush = mapped_column('line_yards_per_rush', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    second_level_yards_per_rush = mapped_column('second_level_yards_per_rush', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    open_field_yards_per_rush = mapped_column('open_field_yards_per_rush', Double, nullable=False)
    epa_per_play = mapped_column('epa_per_play', Double, nullable=False)
    total_epa = mapped_column('total_epa', Double, nullable=False)
    passing_epa = mapped_column('passing_epa', Double, nullable=False)
    epa_per_pass = mapped_column('epa_per_pass', Double, nullable=False)
    rushing_epa = mapped_column('rushing_epa', Double, nullable=False)
    epa_per_rush = mapped_column('epa_per_rush', Double, nullable=False)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    standard_down_success_rate = mapped_column('standard_down_success_rate', Double, nullable=False)
    passing_down_success_rate = mapped_column('passing_down_success_rate', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    deserve_to_win = mapped_column('deserve_to_win', Double, nullable=True)


class LiveGameTeamLineScores(Base):
    __tablename__ = 'live_game_team_line_scores'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_live_game_team_line_scores_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.live_game_team.cfbd_id'], name='fk_live_game_team_line_scores_parent_row_id_live_game_team'),
        Index('ix_live_game_team_line_scores_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('LiveGameTeam', foreign_keys=[parent_row_id])


class Matchup(Base):
    __tablename__ = 'matchup'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team1 = mapped_column('team1', Text, nullable=False)
    team2 = mapped_column('team2', Text, nullable=False)
    start_year = mapped_column('start_year', Integer, nullable=True)
    end_year = mapped_column('end_year', Integer, nullable=True)
    team1_wins = mapped_column('team1_wins', Integer, nullable=False)
    team2_wins = mapped_column('team2_wins', Integer, nullable=False)
    ties = mapped_column('ties', Integer, nullable=False)


class MatchupGame(Base):
    __tablename__ = 'matchup_game'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    date = mapped_column('date', Text, nullable=False)
    neutral_site = mapped_column('neutral_site', Boolean, nullable=False)
    venue = mapped_column('venue', Text, nullable=True)
    home_team = mapped_column('home_team', Text, nullable=False)
    home_score = mapped_column('home_score', Integer, nullable=True)
    away_team = mapped_column('away_team', Text, nullable=False)
    away_score = mapped_column('away_score', Integer, nullable=True)
    winner = mapped_column('winner', Text, nullable=True)


class NflTeam(Base):
    __tablename__ = 'nfl_team'
    __table_args__ = (
        PrimaryKeyConstraint('nfl_team_id', name='pk_nfl_team_nfl_team_id'),
        {'schema': 'cfbd'},
    )
    nfl_team_id = mapped_column('nfl_team_id', Integer, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    location = mapped_column('location', Text, nullable=False)
    nickname = mapped_column('nickname', Text, nullable=True)
    display_name = mapped_column('display_name', Text, nullable=True)
    logo = mapped_column('logo', Text, nullable=True)


class PassingLocationProduction(Base):
    __tablename__ = 'passing_location_production'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    attempts = mapped_column('attempts', Integer, nullable=False)
    completions = mapped_column('completions', Integer, nullable=False)
    incompletions = mapped_column('incompletions', Integer, nullable=False)
    interceptions = mapped_column('interceptions', Integer, nullable=False)
    completion_rate = mapped_column('completion_rate', Double, nullable=True)
    air_yards_attempts_available = mapped_column('air_yards_attempts_available', Integer, nullable=False)
    total_air_yards = mapped_column('total_air_yards', Integer, nullable=True)
    average_depth_of_target = mapped_column('average_depth_of_target', Double, nullable=True)
    total_yards_attempts_available = mapped_column('total_yards_attempts_available', Integer, nullable=False)
    total_yards = mapped_column('total_yards', Integer, nullable=True)
    yards_after_catch_attempts_available = mapped_column('yards_after_catch_attempts_available', Integer, nullable=False)
    total_yards_after_catch = mapped_column('total_yards_after_catch', Integer, nullable=True)
    average_yards_after_catch = mapped_column('average_yards_after_catch', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    ppa_attempts_available = mapped_column('ppa_attempts_available', Integer, nullable=False)
    success_attempts_available = mapped_column('success_attempts_available', Integer, nullable=False)
    successful_attempts = mapped_column('successful_attempts', Integer, nullable=False)
    successful_ppa_attempts_available = mapped_column('successful_ppa_attempts_available', Integer, nullable=False)
    yards_per_attempt = mapped_column('yards_per_attempt', Double, nullable=True)
    air_yards_per_attempt = mapped_column('air_yards_per_attempt', Double, nullable=True)


class PassingLocations(Base):
    __tablename__ = 'passing_locations'
    __table_args__ = (
        ForeignKeyConstraint(['short_left_ref_id'], ['cfbd.passing_location_production.cfbd_id'], name='fk_passing_locations_short_left_ref_id_passing_locatio_cb49a2cb'),
        ForeignKeyConstraint(['short_middle_ref_id'], ['cfbd.passing_location_production.cfbd_id'], name='fk_passing_locations_short_middle_ref_id_passing_locat_98d1eb63'),
        ForeignKeyConstraint(['short_right_ref_id'], ['cfbd.passing_location_production.cfbd_id'], name='fk_passing_locations_short_right_ref_id_passing_locati_5ef99c34'),
        ForeignKeyConstraint(['deep_left_ref_id'], ['cfbd.passing_location_production.cfbd_id'], name='fk_passing_locations_deep_left_ref_id_passing_location_93fb3659'),
        ForeignKeyConstraint(['deep_middle_ref_id'], ['cfbd.passing_location_production.cfbd_id'], name='fk_passing_locations_deep_middle_ref_id_passing_locati_4afcb94f'),
        ForeignKeyConstraint(['deep_right_ref_id'], ['cfbd.passing_location_production.cfbd_id'], name='fk_passing_locations_deep_right_ref_id_passing_locatio_53524a2f'),
        ForeignKeyConstraint(['unknown_ref_id'], ['cfbd.passing_location_production.cfbd_id'], name='fk_passing_locations_unknown_ref_id_passing_location_production'),
        Index('ix_passing_locations_short_left_ref_id', 'short_left_ref_id'),
        Index('ix_passing_locations_short_middle_ref_id', 'short_middle_ref_id'),
        Index('ix_passing_locations_short_right_ref_id', 'short_right_ref_id'),
        Index('ix_passing_locations_deep_left_ref_id', 'deep_left_ref_id'),
        Index('ix_passing_locations_deep_middle_ref_id', 'deep_middle_ref_id'),
        Index('ix_passing_locations_deep_right_ref_id', 'deep_right_ref_id'),
        Index('ix_passing_locations_unknown_ref_id', 'unknown_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    short_left_ref_id = mapped_column('short_left_ref_id', BigInteger, nullable=False)
    short_middle_ref_id = mapped_column('short_middle_ref_id', BigInteger, nullable=False)
    short_right_ref_id = mapped_column('short_right_ref_id', BigInteger, nullable=False)
    deep_left_ref_id = mapped_column('deep_left_ref_id', BigInteger, nullable=False)
    deep_middle_ref_id = mapped_column('deep_middle_ref_id', BigInteger, nullable=False)
    deep_right_ref_id = mapped_column('deep_right_ref_id', BigInteger, nullable=False)
    unknown_ref_id = mapped_column('unknown_ref_id', BigInteger, nullable=False)
    short_left = relationship('PassingLocationProduction', foreign_keys=[short_left_ref_id])
    short_middle = relationship('PassingLocationProduction', foreign_keys=[short_middle_ref_id])
    short_right = relationship('PassingLocationProduction', foreign_keys=[short_right_ref_id])
    deep_left = relationship('PassingLocationProduction', foreign_keys=[deep_left_ref_id])
    deep_middle = relationship('PassingLocationProduction', foreign_keys=[deep_middle_ref_id])
    deep_right = relationship('PassingLocationProduction', foreign_keys=[deep_right_ref_id])
    unknown = relationship('PassingLocationProduction', foreign_keys=[unknown_ref_id])


class PassingPlay(Base):
    __tablename__ = 'passing_play'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_passing_play_season_type_enum'),
        CheckConstraint('"outcome" IN (\'completion\', \'incompletion\', \'interception\')', name='ck_passing_play_outcome_enum'),
        CheckConstraint('"pass_depth" IN (\'short\', \'deep\')', name='ck_passing_play_pass_depth_enum'),
        CheckConstraint('"pass_direction" IN (\'left\', \'middle\', \'right\')', name='ck_passing_play_pass_direction_enum'),
        CheckConstraint('"pass_location" IN (\'short left\', \'short middle\', \'short right\', \'deep left\', \'deep middle\', \'deep right\')', name='ck_passing_play_pass_location_enum'),
        CheckConstraint('"parse_status" IN (\'complete\', \'partial\', \'invalid\')', name='ck_passing_play_parse_status_enum'),
        ForeignKeyConstraint(['clock_ref_id'], ['cfbd.passing_play_clock.cfbd_id'], name='fk_passing_play_clock_ref_id_passing_play_clock'),
        ForeignKeyConstraint(['passer_id'], ['cfbd.player.id'], name='fk_passing_play_passer_id_player'),
        ForeignKeyConstraint(['target_id'], ['cfbd.player.id'], name='fk_passing_play_target_id_player'),
        Index('ix_passing_play_clock_ref_id', 'clock_ref_id'),
        Index('ix_passing_play_passer_id', 'passer_id'),
        Index('ix_passing_play_target_id', 'target_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    play_id = mapped_column('play_id', Text, nullable=False)
    drive_id = mapped_column('drive_id', Text, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    offense_id = mapped_column('offense_id', Integer, nullable=False)
    offense = mapped_column('offense', Text, nullable=False)
    offense_conference = mapped_column('offense_conference', Text, nullable=True)
    defense_id = mapped_column('defense_id', Integer, nullable=False)
    defense = mapped_column('defense', Text, nullable=False)
    defense_conference = mapped_column('defense_conference', Text, nullable=True)
    period = mapped_column('period', Integer, nullable=False)
    clock_ref_id = mapped_column('clock_ref_id', BigInteger, nullable=False)
    down = mapped_column('down', Integer, nullable=False)
    distance = mapped_column('distance', Integer, nullable=False)
    play_text = mapped_column('play_text', Text, nullable=True)
    passer_id = mapped_column('passer_id', Text, nullable=True)
    passer = mapped_column('passer', Text, nullable=True)
    target_id = mapped_column('target_id', Text, nullable=True)
    target = mapped_column('target', Text, nullable=True)
    outcome = mapped_column('outcome', Text, nullable=False)
    air_yards = mapped_column('air_yards', Integer, nullable=True)
    pass_depth = mapped_column('pass_depth', Text, nullable=True)
    pass_direction = mapped_column('pass_direction', Text, nullable=True)
    pass_location = mapped_column('pass_location', Text, nullable=True)
    total_yards = mapped_column('total_yards', Integer, nullable=True)
    yards_after_catch = mapped_column('yards_after_catch', Integer, nullable=True)
    start_yardline = mapped_column('start_yardline', Integer, nullable=False)
    start_yards_to_goal = mapped_column('start_yards_to_goal', Integer, nullable=False)
    target_yards_to_goal = mapped_column('target_yards_to_goal', Integer, nullable=True)
    is_spike = mapped_column('is_spike', Boolean, nullable=False)
    is_throwaway = mapped_column('is_throwaway', Boolean, nullable=False)
    is_intentional_grounding = mapped_column('is_intentional_grounding', Boolean, nullable=False)
    completion_probability = mapped_column('completion_probability', Double, nullable=True)
    cpoe = mapped_column('cpoe', Double, nullable=True)
    parse_status = mapped_column('parse_status', Text, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=True)
    success = mapped_column('success', Boolean, nullable=True)
    location_analysis_eligible = mapped_column('location_analysis_eligible', Boolean, nullable=False)
    clock = relationship('PassingPlayClock', foreign_keys=[clock_ref_id])
    passer_2 = relationship('Player', foreign_keys=[passer_id])
    target_2 = relationship('Player', foreign_keys=[target_id])


class PassingPlayClock(Base):
    __tablename__ = 'passing_play_clock'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    minutes = mapped_column('minutes', Integer, nullable=False)
    seconds = mapped_column('seconds', Integer, nullable=False)


class PassingProduction(Base):
    __tablename__ = 'passing_production'
    __table_args__ = (
        ForeignKeyConstraint(['locations_ref_id'], ['cfbd.passing_locations.cfbd_id'], name='fk_passing_production_locations_ref_id_passing_locations'),
        Index('ix_passing_production_locations_ref_id', 'locations_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    attempts = mapped_column('attempts', Integer, nullable=False)
    completions = mapped_column('completions', Integer, nullable=False)
    incompletions = mapped_column('incompletions', Integer, nullable=False)
    interceptions = mapped_column('interceptions', Integer, nullable=False)
    completion_rate = mapped_column('completion_rate', Double, nullable=True)
    air_yards_attempts_available = mapped_column('air_yards_attempts_available', Integer, nullable=False)
    total_air_yards = mapped_column('total_air_yards', Integer, nullable=True)
    average_depth_of_target = mapped_column('average_depth_of_target', Double, nullable=True)
    total_yards_attempts_available = mapped_column('total_yards_attempts_available', Integer, nullable=False)
    total_yards = mapped_column('total_yards', Integer, nullable=True)
    yards_after_catch_attempts_available = mapped_column('yards_after_catch_attempts_available', Integer, nullable=False)
    total_yards_after_catch = mapped_column('total_yards_after_catch', Integer, nullable=True)
    average_yards_after_catch = mapped_column('average_yards_after_catch', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    ppa_attempts_available = mapped_column('ppa_attempts_available', Integer, nullable=False)
    success_attempts_available = mapped_column('success_attempts_available', Integer, nullable=False)
    successful_attempts = mapped_column('successful_attempts', Integer, nullable=False)
    successful_ppa_attempts_available = mapped_column('successful_ppa_attempts_available', Integer, nullable=False)
    cpoe_attempts_available = mapped_column('cpoe_attempts_available', Integer, nullable=False)
    cpoe_completions = mapped_column('cpoe_completions', Integer, nullable=False)
    expected_completions = mapped_column('expected_completions', Double, nullable=True)
    expected_completion_rate = mapped_column('expected_completion_rate', Double, nullable=True)
    cpoe = mapped_column('cpoe', Double, nullable=True)
    location_eligible_attempts = mapped_column('location_eligible_attempts', Integer, nullable=False)
    location_available_attempts = mapped_column('location_available_attempts', Integer, nullable=False)
    locations_ref_id = mapped_column('locations_ref_id', BigInteger, nullable=False)
    locations = relationship('PassingLocations', foreign_keys=[locations_ref_id])


class PickKickerPaarExcludeKeyofKickerPaarAttempts(Base):
    __tablename__ = 'pick_kicker_paar_exclude_keyof_kicker_paar_attempts'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_pick_kicker_paar_exclude_keyof_kicker_paar_attempts_df493efa'),
        Index('ix_pick_kicker_paar_exclude_keyof_kicker_paar_attempts_cddce2d5', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    year = mapped_column('year', Integer, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    athlete_name = mapped_column('athlete_name', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    paar = mapped_column('paar', Double, nullable=False)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class PickPlayerWeightedEpaExcludeKeyofPlayerWeightedEpaPlays(Base):
    __tablename__ = 'pick_player_weighted_epa_exclude_keyof_player_weighted_epa_plays'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_pick_player_weighted_epa_exclude_keyof_player_weigh_c0ef3b3e'),
        Index('ix_pick_player_weighted_epa_exclude_keyof_player_weigh_be6d40ef', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    year = mapped_column('year', Integer, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    athlete_name = mapped_column('athlete_name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    wepa = mapped_column('wepa', Double, nullable=False)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class Play(Base):
    __tablename__ = 'play'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Text, nullable=False)
    drive_id = mapped_column('drive_id', Text, nullable=False)
    game_id = mapped_column('game_id', Integer, nullable=False)
    drive_number = mapped_column('drive_number', Integer, nullable=True)
    play_number = mapped_column('play_number', Integer, nullable=True)
    offense = mapped_column('offense', Text, nullable=False)
    offense_conference = mapped_column('offense_conference', Text, nullable=True)
    offense_score = mapped_column('offense_score', Integer, nullable=False)
    defense = mapped_column('defense', Text, nullable=False)
    home = mapped_column('home', Text, nullable=False)
    away = mapped_column('away', Text, nullable=False)
    defense_conference = mapped_column('defense_conference', Text, nullable=True)
    defense_score = mapped_column('defense_score', Integer, nullable=False)
    period = mapped_column('period', Integer, nullable=False)
    offense_timeouts = mapped_column('offense_timeouts', Integer, nullable=True)
    defense_timeouts = mapped_column('defense_timeouts', Integer, nullable=True)
    yardline = mapped_column('yardline', Integer, nullable=False)
    yards_to_goal = mapped_column('yards_to_goal', Integer, nullable=False)
    down = mapped_column('down', Integer, nullable=False)
    distance = mapped_column('distance', Integer, nullable=False)
    yards_gained = mapped_column('yards_gained', Integer, nullable=False)
    scoring = mapped_column('scoring', Boolean, nullable=False)
    play_type = mapped_column('play_type', Text, nullable=False)
    play_text = mapped_column('play_text', Text, nullable=True)
    ppa = mapped_column('ppa', Double, nullable=True)
    wallclock = mapped_column('wallclock', Text, nullable=True)


class PlayClock(Base):
    __tablename__ = 'play_clock'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.play.cfbd_id'], name='fk_play_clock_parent_row_id_play'),
        Index('ix_play_clock_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    seconds = mapped_column('seconds', Integer, nullable=True)
    minutes = mapped_column('minutes', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('Play', foreign_keys=[parent_row_id])


class PlayStat(Base):
    __tablename__ = 'play_stat'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_play_stat_athlete_id_player'),
        Index('ix_play_stat_athlete_id', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Double, nullable=False)
    season = mapped_column('season', Double, nullable=False)
    week = mapped_column('week', Double, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    opponent = mapped_column('opponent', Text, nullable=False)
    team_score = mapped_column('team_score', Double, nullable=False)
    opponent_score = mapped_column('opponent_score', Double, nullable=False)
    drive_id = mapped_column('drive_id', Text, nullable=False)
    play_id = mapped_column('play_id', Text, nullable=False)
    period = mapped_column('period', Double, nullable=False)
    yards_to_goal = mapped_column('yards_to_goal', Double, nullable=False)
    down = mapped_column('down', Double, nullable=False)
    distance = mapped_column('distance', Double, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    athlete_name = mapped_column('athlete_name', Text, nullable=False)
    stat_type = mapped_column('stat_type', Text, nullable=False)
    stat = mapped_column('stat', Double, nullable=False)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class PlayStatClock(Base):
    __tablename__ = 'play_stat_clock'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.play_stat.cfbd_id'], name='fk_play_stat_clock_parent_row_id_play_stat'),
        Index('ix_play_stat_clock_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    seconds = mapped_column('seconds', Double, nullable=True)
    minutes = mapped_column('minutes', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayStat', foreign_keys=[parent_row_id])


class PlayStatType(Base):
    __tablename__ = 'play_stat_type'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    name = mapped_column('name', Text, nullable=False)


class PlayType(Base):
    __tablename__ = 'play_type'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    text = mapped_column('text', Text, nullable=False)
    abbreviation = mapped_column('abbreviation', Text, nullable=True)


class PlayWinProbability(Base):
    __tablename__ = 'play_win_probability'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    play_id = mapped_column('play_id', Text, nullable=False)
    play_text = mapped_column('play_text', Text, nullable=False)
    home_id = mapped_column('home_id', Integer, nullable=False)
    home = mapped_column('home', Text, nullable=False)
    away_id = mapped_column('away_id', Integer, nullable=False)
    away = mapped_column('away', Text, nullable=False)
    spread = mapped_column('spread', Double, nullable=False)
    home_ball = mapped_column('home_ball', Boolean, nullable=False)
    home_score = mapped_column('home_score', Integer, nullable=False)
    away_score = mapped_column('away_score', Integer, nullable=False)
    yard_line = mapped_column('yard_line', Integer, nullable=False)
    down = mapped_column('down', Integer, nullable=False)
    distance = mapped_column('distance', Integer, nullable=False)
    home_win_probability = mapped_column('home_win_probability', Double, nullable=False)
    play_number = mapped_column('play_number', Integer, nullable=False)


class Player(Base):
    __tablename__ = 'player'
    __table_args__ = (
        PrimaryKeyConstraint('id', name='pk_player_id'),
        {'schema': 'cfbd'},
    )
    id = mapped_column('id', Text, nullable=False)


class PlayerGamePredictedPointsAdded(Base):
    __tablename__ = 'player_game_predicted_points_added'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_player_game_predicted_points_added_season_type_enum'),
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_player_game_predicted_points_added_id_player'),
        Index('ix_player_game_predicted_points_added_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    opponent = mapped_column('opponent', Text, nullable=False)
    player = relationship('Player', foreign_keys=[id])


class PlayerGamePredictedPointsAddedAveragePpa(Base):
    __tablename__ = 'player_game_predicted_points_added_average_ppa'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_game_predicted_points_added.cfbd_id'], name='fk_player_game_predicted_points_added_average_ppa_pare_385293d6'),
        Index('ix_player_game_predicted_points_added_average_ppa_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    all = mapped_column('all', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerGamePredictedPointsAdded', foreign_keys=[parent_row_id])


class PlayerGameSuccessRate(Base):
    __tablename__ = 'player_game_success_rate'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'allstar\', \'postseason\', \'preseason\', \'regular\', \'spring_postseason\', \'spring_regular\')', name='ck_player_game_success_rate_season_type_enum'),
        ForeignKeyConstraint(['passing_ref_id'], ['cfbd.player_success_rate_split.cfbd_id'], name='fk_player_game_success_rate_passing_ref_id_player_succ_47f05dc9'),
        ForeignKeyConstraint(['rushing_ref_id'], ['cfbd.player_success_rate_split.cfbd_id'], name='fk_player_game_success_rate_rushing_ref_id_player_succ_dbf33361'),
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_player_game_success_rate_id_player'),
        Index('ix_player_game_success_rate_passing_ref_id', 'passing_ref_id'),
        Index('ix_player_game_success_rate_rushing_ref_id', 'rushing_ref_id'),
        Index('ix_player_game_success_rate_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    game_id = mapped_column('game_id', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    opponent = mapped_column('opponent', Text, nullable=False)
    passing_ref_id = mapped_column('passing_ref_id', BigInteger, nullable=False)
    rushing_ref_id = mapped_column('rushing_ref_id', BigInteger, nullable=False)
    passing = relationship('PlayerSuccessRateSplit', foreign_keys=[passing_ref_id])
    rushing = relationship('PlayerSuccessRateSplit', foreign_keys=[rushing_ref_id])
    player = relationship('Player', foreign_keys=[id])


class PlayerGameUsage(Base):
    __tablename__ = 'player_game_usage'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    total = mapped_column('total', Double, nullable=False)
    quarter1 = mapped_column('quarter1', Double, nullable=True)
    quarter2 = mapped_column('quarter2', Double, nullable=True)
    quarter3 = mapped_column('quarter3', Double, nullable=True)
    quarter4 = mapped_column('quarter4', Double, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)


class PlayerPassingGame(Base):
    __tablename__ = 'player_passing_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_player_passing_game_season_type_enum'),
        ForeignKeyConstraint(['locations_ref_id'], ['cfbd.passing_locations.cfbd_id'], name='fk_player_passing_game_locations_ref_id_passing_locations'),
        ForeignKeyConstraint(['player_id'], ['cfbd.player.id'], name='fk_player_passing_game_player_id_player'),
        Index('ix_player_passing_game_locations_ref_id', 'locations_ref_id'),
        Index('ix_player_passing_game_player_id', 'player_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    attempts = mapped_column('attempts', Integer, nullable=False)
    completions = mapped_column('completions', Integer, nullable=False)
    incompletions = mapped_column('incompletions', Integer, nullable=False)
    interceptions = mapped_column('interceptions', Integer, nullable=False)
    completion_rate = mapped_column('completion_rate', Double, nullable=True)
    air_yards_attempts_available = mapped_column('air_yards_attempts_available', Integer, nullable=False)
    total_air_yards = mapped_column('total_air_yards', Integer, nullable=True)
    average_depth_of_target = mapped_column('average_depth_of_target', Double, nullable=True)
    total_yards_attempts_available = mapped_column('total_yards_attempts_available', Integer, nullable=False)
    total_yards = mapped_column('total_yards', Integer, nullable=True)
    yards_after_catch_attempts_available = mapped_column('yards_after_catch_attempts_available', Integer, nullable=False)
    total_yards_after_catch = mapped_column('total_yards_after_catch', Integer, nullable=True)
    average_yards_after_catch = mapped_column('average_yards_after_catch', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    ppa_attempts_available = mapped_column('ppa_attempts_available', Integer, nullable=False)
    success_attempts_available = mapped_column('success_attempts_available', Integer, nullable=False)
    successful_attempts = mapped_column('successful_attempts', Integer, nullable=False)
    successful_ppa_attempts_available = mapped_column('successful_ppa_attempts_available', Integer, nullable=False)
    cpoe_attempts_available = mapped_column('cpoe_attempts_available', Integer, nullable=False)
    cpoe_completions = mapped_column('cpoe_completions', Integer, nullable=False)
    expected_completions = mapped_column('expected_completions', Double, nullable=True)
    expected_completion_rate = mapped_column('expected_completion_rate', Double, nullable=True)
    cpoe = mapped_column('cpoe', Double, nullable=True)
    location_eligible_attempts = mapped_column('location_eligible_attempts', Integer, nullable=False)
    location_available_attempts = mapped_column('location_available_attempts', Integer, nullable=False)
    locations_ref_id = mapped_column('locations_ref_id', BigInteger, nullable=False)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    player_id = mapped_column('player_id', Text, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    opponent = mapped_column('opponent', Text, nullable=False)
    locations = relationship('PassingLocations', foreign_keys=[locations_ref_id])
    player_2 = relationship('Player', foreign_keys=[player_id])


class PlayerPassingSeason(Base):
    __tablename__ = 'player_passing_season'
    __table_args__ = (
        ForeignKeyConstraint(['locations_ref_id'], ['cfbd.passing_locations.cfbd_id'], name='fk_player_passing_season_locations_ref_id_passing_locations'),
        ForeignKeyConstraint(['player_id'], ['cfbd.player.id'], name='fk_player_passing_season_player_id_player'),
        Index('ix_player_passing_season_locations_ref_id', 'locations_ref_id'),
        Index('ix_player_passing_season_player_id', 'player_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    attempts = mapped_column('attempts', Integer, nullable=False)
    completions = mapped_column('completions', Integer, nullable=False)
    incompletions = mapped_column('incompletions', Integer, nullable=False)
    interceptions = mapped_column('interceptions', Integer, nullable=False)
    completion_rate = mapped_column('completion_rate', Double, nullable=True)
    air_yards_attempts_available = mapped_column('air_yards_attempts_available', Integer, nullable=False)
    total_air_yards = mapped_column('total_air_yards', Integer, nullable=True)
    average_depth_of_target = mapped_column('average_depth_of_target', Double, nullable=True)
    total_yards_attempts_available = mapped_column('total_yards_attempts_available', Integer, nullable=False)
    total_yards = mapped_column('total_yards', Integer, nullable=True)
    yards_after_catch_attempts_available = mapped_column('yards_after_catch_attempts_available', Integer, nullable=False)
    total_yards_after_catch = mapped_column('total_yards_after_catch', Integer, nullable=True)
    average_yards_after_catch = mapped_column('average_yards_after_catch', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    ppa_attempts_available = mapped_column('ppa_attempts_available', Integer, nullable=False)
    success_attempts_available = mapped_column('success_attempts_available', Integer, nullable=False)
    successful_attempts = mapped_column('successful_attempts', Integer, nullable=False)
    successful_ppa_attempts_available = mapped_column('successful_ppa_attempts_available', Integer, nullable=False)
    cpoe_attempts_available = mapped_column('cpoe_attempts_available', Integer, nullable=False)
    cpoe_completions = mapped_column('cpoe_completions', Integer, nullable=False)
    expected_completions = mapped_column('expected_completions', Double, nullable=True)
    expected_completion_rate = mapped_column('expected_completion_rate', Double, nullable=True)
    cpoe = mapped_column('cpoe', Double, nullable=True)
    location_eligible_attempts = mapped_column('location_eligible_attempts', Integer, nullable=False)
    location_available_attempts = mapped_column('location_available_attempts', Integer, nullable=False)
    locations_ref_id = mapped_column('locations_ref_id', BigInteger, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    player_id = mapped_column('player_id', Text, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    locations = relationship('PassingLocations', foreign_keys=[locations_ref_id])
    player_2 = relationship('Player', foreign_keys=[player_id])


class PlayerPpa(Base):
    __tablename__ = 'player_ppa'
    __table_args__ = (
        ForeignKeyConstraint(['average_ref_id'], ['cfbd.player_stats_by_quarter.cfbd_id'], name='fk_player_ppa_average_ref_id_player_stats_by_quarter'),
        ForeignKeyConstraint(['cumulative_ref_id'], ['cfbd.player_stats_by_quarter.cfbd_id'], name='fk_player_ppa_cumulative_ref_id_player_stats_by_quarter'),
        Index('ix_player_ppa_average_ref_id', 'average_ref_id'),
        Index('ix_player_ppa_cumulative_ref_id', 'cumulative_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    average_ref_id = mapped_column('average_ref_id', BigInteger, nullable=False)
    cumulative_ref_id = mapped_column('cumulative_ref_id', BigInteger, nullable=False)
    average = relationship('PlayerStatsByQuarter', foreign_keys=[average_ref_id])
    cumulative = relationship('PlayerStatsByQuarter', foreign_keys=[cumulative_ref_id])


class PlayerPpachartItem(Base):
    __tablename__ = 'player_ppachart_item'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    play_number = mapped_column('play_number', Integer, nullable=False)
    avg_ppa = mapped_column('avg_ppa', Double, nullable=False)


class PlayerPuntReturnProduction(Base):
    __tablename__ = 'player_punt_return_production'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    returns = mapped_column('returns', Integer, nullable=False)
    return_yards_available = mapped_column('return_yards_available', Integer, nullable=False)
    return_yards = mapped_column('return_yards', Integer, nullable=True)
    yards_per_return = mapped_column('yards_per_return', Double, nullable=True)
    longest_return = mapped_column('longest_return', Integer, nullable=True)
    returns20_plus = mapped_column('returns20_plus', Integer, nullable=False)
    return_touchdowns = mapped_column('return_touchdowns', Integer, nullable=False)
    fair_catches = mapped_column('fair_catches', Integer, nullable=False)
    muffs = mapped_column('muffs', Integer, nullable=False)
    blocks = mapped_column('blocks', Integer, nullable=False)


class PlayerPuntingGame(Base):
    __tablename__ = 'player_punting_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_player_punting_game_season_type_enum'),
        ForeignKeyConstraint(['punting_ref_id'], ['cfbd.player_punting_production.cfbd_id'], name='fk_player_punting_game_punting_ref_id_player_punting_production'),
        ForeignKeyConstraint(['returning_ref_id'], ['cfbd.player_punt_return_production.cfbd_id'], name='fk_player_punting_game_returning_ref_id_player_punt_re_725f1c96'),
        ForeignKeyConstraint(['player_id'], ['cfbd.player.id'], name='fk_player_punting_game_player_id_player'),
        Index('ix_player_punting_game_punting_ref_id', 'punting_ref_id'),
        Index('ix_player_punting_game_returning_ref_id', 'returning_ref_id'),
        Index('ix_player_punting_game_player_id', 'player_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    player_id = mapped_column('player_id', Text, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    opponent = mapped_column('opponent', Text, nullable=False)
    punting_ref_id = mapped_column('punting_ref_id', BigInteger, nullable=True)
    returning_ref_id = mapped_column('returning_ref_id', BigInteger, nullable=True)
    punting = relationship('PlayerPuntingProduction', foreign_keys=[punting_ref_id])
    returning = relationship('PlayerPuntReturnProduction', foreign_keys=[returning_ref_id])
    player_2 = relationship('Player', foreign_keys=[player_id])


class PlayerPuntingProduction(Base):
    __tablename__ = 'player_punting_production'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    punts = mapped_column('punts', Integer, nullable=False)
    punt_yards_available = mapped_column('punt_yards_available', Integer, nullable=False)
    punt_yards = mapped_column('punt_yards', Integer, nullable=True)
    yards_per_punt = mapped_column('yards_per_punt', Double, nullable=True)
    longest_punt = mapped_column('longest_punt', Integer, nullable=True)
    punts50_plus = mapped_column('punts50_plus', Integer, nullable=False)
    net_punt_yards_available = mapped_column('net_punt_yards_available', Integer, nullable=False)
    net_punt_yards = mapped_column('net_punt_yards', Integer, nullable=True)
    net_yards_per_punt = mapped_column('net_yards_per_punt', Double, nullable=True)
    touchbacks = mapped_column('touchbacks', Integer, nullable=False)
    fair_catches = mapped_column('fair_catches', Integer, nullable=False)
    out_of_bounds = mapped_column('out_of_bounds', Integer, nullable=False)
    downed = mapped_column('downed', Integer, nullable=False)
    inside20 = mapped_column('inside20', Integer, nullable=False)
    blocked = mapped_column('blocked', Integer, nullable=False)


class PlayerPuntingSeason(Base):
    __tablename__ = 'player_punting_season'
    __table_args__ = (
        ForeignKeyConstraint(['punting_ref_id'], ['cfbd.player_punting_production.cfbd_id'], name='fk_player_punting_season_punting_ref_id_player_punting_487b30e6'),
        ForeignKeyConstraint(['returning_ref_id'], ['cfbd.player_punt_return_production.cfbd_id'], name='fk_player_punting_season_returning_ref_id_player_punt__f8263a1f'),
        ForeignKeyConstraint(['player_id'], ['cfbd.player.id'], name='fk_player_punting_season_player_id_player'),
        Index('ix_player_punting_season_punting_ref_id', 'punting_ref_id'),
        Index('ix_player_punting_season_returning_ref_id', 'returning_ref_id'),
        Index('ix_player_punting_season_player_id', 'player_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    player_id = mapped_column('player_id', Text, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    punting_ref_id = mapped_column('punting_ref_id', BigInteger, nullable=True)
    returning_ref_id = mapped_column('returning_ref_id', BigInteger, nullable=True)
    punting = relationship('PlayerPuntingProduction', foreign_keys=[punting_ref_id])
    returning = relationship('PlayerPuntReturnProduction', foreign_keys=[returning_ref_id])
    player_2 = relationship('Player', foreign_keys=[player_id])


class PlayerRushingGame(Base):
    __tablename__ = 'player_rushing_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_player_rushing_game_season_type_enum'),
        ForeignKeyConstraint(['player_id'], ['cfbd.player.id'], name='fk_player_rushing_game_player_id_player'),
        Index('ix_player_rushing_game_player_id', 'player_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    attempts = mapped_column('attempts', Integer, nullable=False)
    rushing_yards_available = mapped_column('rushing_yards_available', Integer, nullable=False)
    total_rushing_yards = mapped_column('total_rushing_yards', Integer, nullable=True)
    yards_per_carry = mapped_column('yards_per_carry', Double, nullable=True)
    individual_attempts = mapped_column('individual_attempts', Integer, nullable=False)
    unattributed_attempts = mapped_column('unattributed_attempts', Integer, nullable=False)
    sacks = mapped_column('sacks', Integer, nullable=False)
    kneels = mapped_column('kneels', Integer, nullable=False)
    team_rushes = mapped_column('team_rushes', Integer, nullable=False)
    multi_carrier_attempts = mapped_column('multi_carrier_attempts', Integer, nullable=False)
    direction_eligible_attempts = mapped_column('direction_eligible_attempts', Integer, nullable=False)
    direction_available_attempts = mapped_column('direction_available_attempts', Integer, nullable=False)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    player_id = mapped_column('player_id', Text, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    opponent = mapped_column('opponent', Text, nullable=False)
    player_2 = relationship('Player', foreign_keys=[player_id])


class PlayerRushingGameDirections(Base):
    __tablename__ = 'player_rushing_game_directions'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_rushing_game.cfbd_id'], name='fk_player_rushing_game_directions_parent_row_id_player_c7958a67'),
        ForeignKeyConstraint(['unknown_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_game_directions_unknown_ref_id_rushi_010cc23d'),
        ForeignKeyConstraint(['right_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_game_directions_right_ref_id_rushing_0a90aa2b'),
        ForeignKeyConstraint(['middle_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_game_directions_middle_ref_id_rushin_326c8d6a'),
        ForeignKeyConstraint(['left_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_game_directions_left_ref_id_rushing__090b3434'),
        Index('ix_player_rushing_game_directions_parent_row_id', 'parent_row_id'),
        Index('ix_player_rushing_game_directions_unknown_ref_id', 'unknown_ref_id'),
        Index('ix_player_rushing_game_directions_right_ref_id', 'right_ref_id'),
        Index('ix_player_rushing_game_directions_middle_ref_id', 'middle_ref_id'),
        Index('ix_player_rushing_game_directions_left_ref_id', 'left_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    unknown_ref_id = mapped_column('unknown_ref_id', BigInteger, nullable=False)
    right_ref_id = mapped_column('right_ref_id', BigInteger, nullable=False)
    middle_ref_id = mapped_column('middle_ref_id', BigInteger, nullable=False)
    left_ref_id = mapped_column('left_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerRushingGame', foreign_keys=[parent_row_id])
    unknown = relationship('RushingDirectionProduction', foreign_keys=[unknown_ref_id])
    right = relationship('RushingDirectionProduction', foreign_keys=[right_ref_id])
    middle = relationship('RushingDirectionProduction', foreign_keys=[middle_ref_id])
    left = relationship('RushingDirectionProduction', foreign_keys=[left_ref_id])


class PlayerRushingSeason(Base):
    __tablename__ = 'player_rushing_season'
    __table_args__ = (
        ForeignKeyConstraint(['player_id'], ['cfbd.player.id'], name='fk_player_rushing_season_player_id_player'),
        Index('ix_player_rushing_season_player_id', 'player_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    attempts = mapped_column('attempts', Integer, nullable=False)
    rushing_yards_available = mapped_column('rushing_yards_available', Integer, nullable=False)
    total_rushing_yards = mapped_column('total_rushing_yards', Integer, nullable=True)
    yards_per_carry = mapped_column('yards_per_carry', Double, nullable=True)
    individual_attempts = mapped_column('individual_attempts', Integer, nullable=False)
    unattributed_attempts = mapped_column('unattributed_attempts', Integer, nullable=False)
    sacks = mapped_column('sacks', Integer, nullable=False)
    kneels = mapped_column('kneels', Integer, nullable=False)
    team_rushes = mapped_column('team_rushes', Integer, nullable=False)
    multi_carrier_attempts = mapped_column('multi_carrier_attempts', Integer, nullable=False)
    direction_eligible_attempts = mapped_column('direction_eligible_attempts', Integer, nullable=False)
    direction_available_attempts = mapped_column('direction_available_attempts', Integer, nullable=False)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    player_id = mapped_column('player_id', Text, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    player_2 = relationship('Player', foreign_keys=[player_id])


class PlayerRushingSeasonDirections(Base):
    __tablename__ = 'player_rushing_season_directions'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_rushing_season.cfbd_id'], name='fk_player_rushing_season_directions_parent_row_id_play_57b48ff7'),
        ForeignKeyConstraint(['unknown_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_season_directions_unknown_ref_id_rus_263f9e8c'),
        ForeignKeyConstraint(['right_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_season_directions_right_ref_id_rushi_4bf4258c'),
        ForeignKeyConstraint(['middle_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_season_directions_middle_ref_id_rush_38a593bd'),
        ForeignKeyConstraint(['left_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_player_rushing_season_directions_left_ref_id_rushin_82961006'),
        Index('ix_player_rushing_season_directions_parent_row_id', 'parent_row_id'),
        Index('ix_player_rushing_season_directions_unknown_ref_id', 'unknown_ref_id'),
        Index('ix_player_rushing_season_directions_right_ref_id', 'right_ref_id'),
        Index('ix_player_rushing_season_directions_middle_ref_id', 'middle_ref_id'),
        Index('ix_player_rushing_season_directions_left_ref_id', 'left_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    unknown_ref_id = mapped_column('unknown_ref_id', BigInteger, nullable=False)
    right_ref_id = mapped_column('right_ref_id', BigInteger, nullable=False)
    middle_ref_id = mapped_column('middle_ref_id', BigInteger, nullable=False)
    left_ref_id = mapped_column('left_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerRushingSeason', foreign_keys=[parent_row_id])
    unknown = relationship('RushingDirectionProduction', foreign_keys=[unknown_ref_id])
    right = relationship('RushingDirectionProduction', foreign_keys=[right_ref_id])
    middle = relationship('RushingDirectionProduction', foreign_keys=[middle_ref_id])
    left = relationship('RushingDirectionProduction', foreign_keys=[left_ref_id])


class PlayerSearchResult(Base):
    __tablename__ = 'player_search_result'
    __table_args__ = (
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_player_search_result_id_player'),
        Index('ix_player_search_result_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    first_name = mapped_column('first_name', Text, nullable=True)
    last_name = mapped_column('last_name', Text, nullable=True)
    weight = mapped_column('weight', Integer, nullable=True)
    height = mapped_column('height', Double, nullable=True)
    jersey = mapped_column('jersey', Integer, nullable=True)
    position = mapped_column('position', Text, nullable=False)
    hometown = mapped_column('hometown', Text, nullable=False)
    team_color = mapped_column('team_color', Text, nullable=False)
    team_color_secondary = mapped_column('team_color_secondary', Text, nullable=False)
    active_start_year = mapped_column('active_start_year', Integer, nullable=True)
    active_end_year = mapped_column('active_end_year', Integer, nullable=True)
    player = relationship('Player', foreign_keys=[id])


class PlayerSearchTeamStint(Base):
    __tablename__ = 'player_search_team_stint'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    start_year = mapped_column('start_year', Integer, nullable=True)
    end_year = mapped_column('end_year', Integer, nullable=True)


class PlayerSeasonOverview(Base):
    __tablename__ = 'player_season_overview'
    __table_args__ = (
        ForeignKeyConstraint(['ppa_ref_id'], ['cfbd.player_season_overview_ppa.cfbd_id'], name='fk_player_season_overview_ppa_ref_id_player_season_overview_ppa'),
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_player_season_overview_id_player'),
        Index('ix_player_season_overview_ppa_ref_id', 'ppa_ref_id'),
        Index('ix_player_season_overview_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    games = mapped_column('games', Integer, nullable=False)
    ppa_ref_id = mapped_column('ppa_ref_id', BigInteger, nullable=True)
    ppa = relationship('PlayerSeasonOverviewPpa', foreign_keys=[ppa_ref_id])
    player = relationship('Player', foreign_keys=[id])


class PlayerSeasonOverviewBoxScoreStats(Base):
    __tablename__ = 'player_season_overview_box_score_stats'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_overview.cfbd_id'], name='fk_player_season_overview_box_score_stats_parent_row_i_f19bd7fd'),
        Index('ix_player_season_overview_box_score_stats_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonOverview', foreign_keys=[parent_row_id])


class PlayerSeasonOverviewCategory(Base):
    __tablename__ = 'player_season_overview_category'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    name = mapped_column('name', Text, nullable=False)


class PlayerSeasonOverviewPpa(Base):
    __tablename__ = 'player_season_overview_ppa'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)


class PlayerSeasonOverviewPpaAverage(Base):
    __tablename__ = 'player_season_overview_ppa_average'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_overview_ppa.cfbd_id'], name='fk_player_season_overview_ppa_average_parent_row_id_pl_2a8ce2ed'),
        Index('ix_player_season_overview_ppa_average_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    all = mapped_column('all', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonOverviewPpa', foreign_keys=[parent_row_id])


class PlayerSeasonOverviewPpaTotal(Base):
    __tablename__ = 'player_season_overview_ppa_total'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_overview_ppa.cfbd_id'], name='fk_player_season_overview_ppa_total_parent_row_id_play_32d050b6'),
        Index('ix_player_season_overview_ppa_total_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    all = mapped_column('all', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonOverviewPpa', foreign_keys=[parent_row_id])


class PlayerSeasonOverviewStat(Base):
    __tablename__ = 'player_season_overview_stat'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    name = mapped_column('name', Text, nullable=False)
    value = mapped_column('value', Text, nullable=False)


class PlayerSeasonOverviewUsage(Base):
    __tablename__ = 'player_season_overview_usage'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_overview.cfbd_id'], name='fk_player_season_overview_usage_parent_row_id_player_s_abd667b1'),
        Index('ix_player_season_overview_usage_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    overall = mapped_column('overall', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonOverview', foreign_keys=[parent_row_id])


class PlayerSeasonPredictedPointsAdded(Base):
    __tablename__ = 'player_season_predicted_points_added'
    __table_args__ = (
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_player_season_predicted_points_added_id_player'),
        Index('ix_player_season_predicted_points_added_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    player = relationship('Player', foreign_keys=[id])


class PlayerSeasonPredictedPointsAddedAveragePpa(Base):
    __tablename__ = 'player_season_predicted_points_added_average_ppa'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_predicted_points_added.cfbd_id'], name='fk_player_season_predicted_points_added_average_ppa_pa_fd44837b'),
        Index('ix_player_season_predicted_points_added_average_ppa_pa_671b5179', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    all = mapped_column('all', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonPredictedPointsAdded', foreign_keys=[parent_row_id])


class PlayerSeasonPredictedPointsAddedTotalPpa(Base):
    __tablename__ = 'player_season_predicted_points_added_total_ppa'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_season_predicted_points_added.cfbd_id'], name='fk_player_season_predicted_points_added_total_ppa_pare_f7e5b443'),
        Index('ix_player_season_predicted_points_added_total_ppa_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    all = mapped_column('all', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerSeasonPredictedPointsAdded', foreign_keys=[parent_row_id])


class PlayerSeasonSuccessRate(Base):
    __tablename__ = 'player_season_success_rate'
    __table_args__ = (
        ForeignKeyConstraint(['passing_ref_id'], ['cfbd.player_success_rate_split.cfbd_id'], name='fk_player_season_success_rate_passing_ref_id_player_su_b994fd20'),
        ForeignKeyConstraint(['rushing_ref_id'], ['cfbd.player_success_rate_split.cfbd_id'], name='fk_player_season_success_rate_rushing_ref_id_player_su_f2a7dfcb'),
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_player_season_success_rate_id_player'),
        Index('ix_player_season_success_rate_passing_ref_id', 'passing_ref_id'),
        Index('ix_player_season_success_rate_rushing_ref_id', 'rushing_ref_id'),
        Index('ix_player_season_success_rate_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    passing_ref_id = mapped_column('passing_ref_id', BigInteger, nullable=False)
    rushing_ref_id = mapped_column('rushing_ref_id', BigInteger, nullable=False)
    passing = relationship('PlayerSuccessRateSplit', foreign_keys=[passing_ref_id])
    rushing = relationship('PlayerSuccessRateSplit', foreign_keys=[rushing_ref_id])
    player = relationship('Player', foreign_keys=[id])


class PlayerSourceAvailability(Base):
    __tablename__ = 'player_source_availability'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_player_source_availability_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'source_error\', \'invalid_data\', NULL)', name='ck_player_source_availability_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PlayerStat(Base):
    __tablename__ = 'player_stat'
    __table_args__ = (
        ForeignKeyConstraint(['player_id'], ['cfbd.player.id'], name='fk_player_stat_player_id_player'),
        Index('ix_player_stat_player_id', 'player_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    player_id = mapped_column('player_id', Text, nullable=False)
    player = mapped_column('player', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    category = mapped_column('category', Text, nullable=False)
    stat_type = mapped_column('stat_type', Text, nullable=False)
    stat = mapped_column('stat', Text, nullable=False)
    player_2 = relationship('Player', foreign_keys=[player_id])


class PlayerStatsByQuarter(Base):
    __tablename__ = 'player_stats_by_quarter'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    total = mapped_column('total', Double, nullable=False)
    quarter1 = mapped_column('quarter1', Double, nullable=True)
    quarter2 = mapped_column('quarter2', Double, nullable=True)
    quarter3 = mapped_column('quarter3', Double, nullable=True)
    quarter4 = mapped_column('quarter4', Double, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)


class PlayerSuccessRateSplit(Base):
    __tablename__ = 'player_success_rate_split'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    plays = mapped_column('plays', Integer, nullable=False)
    successes = mapped_column('successes', Integer, nullable=False)
    success_rate = mapped_column('success_rate', Double, nullable=True)


class PlayerTransfer(Base):
    __tablename__ = 'player_transfer'
    __table_args__ = (
        CheckConstraint('"eligibility" IN (\'Withdrawn\', \'TBD\', \'PendingAppeal\', \'SittingOne\', \'Immediate\')', name='ck_player_transfer_eligibility_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    first_name = mapped_column('first_name', Text, nullable=False)
    last_name = mapped_column('last_name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    origin = mapped_column('origin', Text, nullable=False)
    destination = mapped_column('destination', Text, nullable=True)
    transfer_date = mapped_column('transfer_date', DateTime(timezone=True), nullable=True)
    rating = mapped_column('rating', Double, nullable=True)
    stars = mapped_column('stars', Integer, nullable=True)
    eligibility = mapped_column('eligibility', Text, nullable=True)


class PlayerUsage(Base):
    __tablename__ = 'player_usage'
    __table_args__ = (
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_player_usage_id_player'),
        Index('ix_player_usage_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    player = relationship('Player', foreign_keys=[id])


class PlayerUsageUsage(Base):
    __tablename__ = 'player_usage_usage'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.player_usage.cfbd_id'], name='fk_player_usage_usage_parent_row_id_player_usage'),
        Index('ix_player_usage_usage_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    overall = mapped_column('overall', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PlayerUsage', foreign_keys=[parent_row_id])


class PlayerWeightedEpa(Base):
    __tablename__ = 'player_weighted_epa'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_player_weighted_epa_athlete_id_player'),
        Index('ix_player_weighted_epa_athlete_id', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    athlete_name = mapped_column('athlete_name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    wepa = mapped_column('wepa', Double, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class PlayoffAdvancement(Base):
    __tablename__ = 'playoff_advancement'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    matchup_id = mapped_column('matchup_id', Integer, nullable=False)
    bracket_slot = mapped_column('bracket_slot', Text, nullable=False)
    position = mapped_column('position', Integer, nullable=False)


class PlayoffLinkedGame(Base):
    __tablename__ = 'playoff_linked_game'
    __table_args__ = (
        ForeignKeyConstraint(['home_team_ref_id'], ['cfbd.playoff_team.cfbd_id'], name='fk_playoff_linked_game_home_team_ref_id_playoff_team'),
        ForeignKeyConstraint(['away_team_ref_id'], ['cfbd.playoff_team.cfbd_id'], name='fk_playoff_linked_game_away_team_ref_id_playoff_team'),
        Index('ix_playoff_linked_game_home_team_ref_id', 'home_team_ref_id'),
        Index('ix_playoff_linked_game_away_team_ref_id', 'away_team_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    completed = mapped_column('completed', Boolean, nullable=False)
    home_team_ref_id = mapped_column('home_team_ref_id', BigInteger, nullable=False)
    home_points = mapped_column('home_points', Integer, nullable=True)
    away_team_ref_id = mapped_column('away_team_ref_id', BigInteger, nullable=False)
    away_points = mapped_column('away_points', Integer, nullable=True)
    venue_id = mapped_column('venue_id', Integer, nullable=True)
    venue = mapped_column('venue', Text, nullable=True)
    home_team = relationship('PlayoffTeam', foreign_keys=[home_team_ref_id])
    away_team = relationship('PlayoffTeam', foreign_keys=[away_team_ref_id])


class PlayoffMatchup(Base):
    __tablename__ = 'playoff_matchup'
    __table_args__ = (
        CheckConstraint('"round" IN (\'first_round\', \'quarterfinal\', \'semifinal\', \'championship\')', name='ck_playoff_matchup_round_enum'),
        ForeignKeyConstraint(['game_ref_id'], ['cfbd.playoff_linked_game.cfbd_id'], name='fk_playoff_matchup_game_ref_id_playoff_linked_game'),
        ForeignKeyConstraint(['advances_to_ref_id'], ['cfbd.playoff_advancement.cfbd_id'], name='fk_playoff_matchup_advances_to_ref_id_playoff_advancement'),
        Index('ix_playoff_matchup_game_ref_id', 'game_ref_id'),
        Index('ix_playoff_matchup_advances_to_ref_id', 'advances_to_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    bracket_slot = mapped_column('bracket_slot', Text, nullable=False)
    round = mapped_column('round', Text, nullable=False)
    round_name = mapped_column('round_name', Text, nullable=False)
    round_order = mapped_column('round_order', Integer, nullable=False)
    matchup_order = mapped_column('matchup_order', Integer, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=True)
    bowl_name = mapped_column('bowl_name', Text, nullable=True)
    game_ref_id = mapped_column('game_ref_id', BigInteger, nullable=True)
    advances_to_ref_id = mapped_column('advances_to_ref_id', BigInteger, nullable=True)
    game = relationship('PlayoffLinkedGame', foreign_keys=[game_ref_id])
    advances_to = relationship('PlayoffAdvancement', foreign_keys=[advances_to_ref_id])


class PlayoffMatchupSlot(Base):
    __tablename__ = 'playoff_matchup_slot'
    __table_args__ = (
        ForeignKeyConstraint(['participant_ref_id'], ['cfbd.playoff_team.cfbd_id'], name='fk_playoff_matchup_slot_participant_ref_id_playoff_team'),
        ForeignKeyConstraint(['source_ref_id'], ['cfbd.playoff_matchup_slot_source.cfbd_id'], name='fk_playoff_matchup_slot_source_ref_id_playoff_matchup__2f48f1de'),
        Index('ix_playoff_matchup_slot_participant_ref_id', 'participant_ref_id'),
        Index('ix_playoff_matchup_slot_source_ref_id', 'source_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    seed = mapped_column('seed', Integer, nullable=True)
    participant_ref_id = mapped_column('participant_ref_id', BigInteger, nullable=True)
    source_ref_id = mapped_column('source_ref_id', BigInteger, nullable=True)
    participant = relationship('PlayoffTeam', foreign_keys=[participant_ref_id])
    source = relationship('PlayoffMatchupSlotSource', foreign_keys=[source_ref_id])


class PlayoffMatchupSlotSource(Base):
    __tablename__ = 'playoff_matchup_slot_source'
    __table_args__ = (
        CheckConstraint('"outcome" IN (\'winner\')', name='ck_playoff_matchup_slot_source_outcome_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    matchup_id = mapped_column('matchup_id', Integer, nullable=False)
    bracket_slot = mapped_column('bracket_slot', Text, nullable=False)
    outcome = mapped_column('outcome', Text, nullable=False)


class PlayoffParticipant(Base):
    __tablename__ = 'playoff_participant'
    __table_args__ = (
        CheckConstraint('"bid_type" IN (\'automatic\', \'at_large\')', name='ck_playoff_participant_bid_type_enum'),
        CheckConstraint('"outcome" IN (\'active\', \'eliminated\', \'champion\')', name='ck_playoff_participant_outcome_enum'),
        CheckConstraint('"eliminated_round" IN (\'first_round\', \'quarterfinal\', \'semifinal\', \'championship\')', name='ck_playoff_participant_eliminated_round_enum'),
        ForeignKeyConstraint(['team_ref_id'], ['cfbd.playoff_team.cfbd_id'], name='fk_playoff_participant_team_ref_id_playoff_team'),
        Index('ix_playoff_participant_team_ref_id', 'team_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_ref_id = mapped_column('team_ref_id', BigInteger, nullable=False)
    committee_rank = mapped_column('committee_rank', Integer, nullable=True)
    seed = mapped_column('seed', Integer, nullable=False)
    bid_type = mapped_column('bid_type', Text, nullable=False)
    qualification_reason = mapped_column('qualification_reason', Text, nullable=True)
    conference_champion = mapped_column('conference_champion', Boolean, nullable=False)
    qualifying_conference = mapped_column('qualifying_conference', Text, nullable=True)
    first_round_bye = mapped_column('first_round_bye', Boolean, nullable=False)
    outcome = mapped_column('outcome', Text, nullable=False)
    eliminated_round = mapped_column('eliminated_round', Text, nullable=True)
    team = relationship('PlayoffTeam', foreign_keys=[team_ref_id])


class PlayoffRoundRecord(Base):
    __tablename__ = 'playoff_round_record'
    __table_args__ = (
        CheckConstraint('"code" IN (\'first_round\', \'quarterfinal\', \'semifinal\', \'championship\')', name='ck_playoff_round_record_code_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    code = mapped_column('code', Text, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    order = mapped_column('order', Integer, nullable=False)


class PlayoffTeam(Base):
    __tablename__ = 'playoff_team'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    school = mapped_column('school', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)


class Poll(Base):
    __tablename__ = 'poll'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    poll = mapped_column('poll', Text, nullable=False)
    is_final = mapped_column('is_final', Boolean, nullable=True)


class PollRank(Base):
    __tablename__ = 'poll_rank'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rank = mapped_column('rank', Integer, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    school = mapped_column('school', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    first_place_votes = mapped_column('first_place_votes', Integer, nullable=True)
    points = mapped_column('points', Integer, nullable=True)


class PollWeek(Base):
    __tablename__ = 'poll_week'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_poll_week_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    week = mapped_column('week', Integer, nullable=False)


class PredictedPointsValue(Base):
    __tablename__ = 'predicted_points_value'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    yard_line = mapped_column('yard_line', Integer, nullable=False)
    predicted_points = mapped_column('predicted_points', Double, nullable=False)


class PregameWinProbability(Base):
    __tablename__ = 'pregame_win_probability'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_pregame_win_probability_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    game_id = mapped_column('game_id', Integer, nullable=False)
    home_team = mapped_column('home_team', Text, nullable=False)
    away_team = mapped_column('away_team', Text, nullable=False)
    spread = mapped_column('spread', Double, nullable=False)
    home_win_probability = mapped_column('home_win_probability', Double, nullable=False)


class PreviewAdjustedTeamMetrics(Base):
    __tablename__ = 'preview_adjusted_team_metrics'
    __table_args__ = (
        ForeignKeyConstraint(['metrics_ref_id'], ['cfbd.adjusted_team_metrics.cfbd_id'], name='fk_preview_adjusted_team_metrics_metrics_ref_id_adjust_04754fe3'),
        Index('ix_preview_adjusted_team_metrics_metrics_ref_id', 'metrics_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    is_previous_season = mapped_column('is_previous_season', Boolean, nullable=False)
    metrics_ref_id = mapped_column('metrics_ref_id', BigInteger, nullable=False)
    metrics = relationship('AdjustedTeamMetrics', foreign_keys=[metrics_ref_id])


class PreviewBroadcast(Base):
    __tablename__ = 'preview_broadcast'
    __table_args__ = (
        CheckConstraint('"media_type" IN (\'tv\', \'radio\', \'web\', \'ppv\', \'mobile\')', name='ck_preview_broadcast_media_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    media_type = mapped_column('media_type', Text, nullable=False)
    outlet = mapped_column('outlet', Text, nullable=False)


class PreviewKeyPlayer(Base):
    __tablename__ = 'preview_key_player'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_preview_key_player_athlete_id_player'),
        Index('ix_preview_key_player_athlete_id', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=True)
    position = mapped_column('position', Text, nullable=True)
    usage = mapped_column('usage', Double, nullable=True)
    average_ppa = mapped_column('average_ppa', Double, nullable=True)
    total_ppa = mapped_column('total_ppa', Double, nullable=True)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class PreviewKeyPlayers(Base):
    __tablename__ = 'preview_key_players'
    __table_args__ = (
        ForeignKeyConstraint(['ppa_ref_id'], ['cfbd.player_source_availability.cfbd_id'], name='fk_preview_key_players_ppa_ref_id_player_source_availability'),
        ForeignKeyConstraint(['usage_ref_id'], ['cfbd.player_source_availability.cfbd_id'], name='fk_preview_key_players_usage_ref_id_player_source_availability'),
        ForeignKeyConstraint(['passing_ref_id'], ['cfbd.preview_section_preview_key_player_array.cfbd_id'], name='fk_preview_key_players_passing_ref_id_preview_section__3d89afb8'),
        ForeignKeyConstraint(['rushing_ref_id'], ['cfbd.preview_section_preview_key_player_array.cfbd_id'], name='fk_preview_key_players_rushing_ref_id_preview_section__e1dc5e02'),
        ForeignKeyConstraint(['receiving_ref_id'], ['cfbd.preview_section_preview_key_player_array.cfbd_id'], name='fk_preview_key_players_receiving_ref_id_preview_sectio_6847f124'),
        Index('ix_preview_key_players_ppa_ref_id', 'ppa_ref_id'),
        Index('ix_preview_key_players_usage_ref_id', 'usage_ref_id'),
        Index('ix_preview_key_players_passing_ref_id', 'passing_ref_id'),
        Index('ix_preview_key_players_rushing_ref_id', 'rushing_ref_id'),
        Index('ix_preview_key_players_receiving_ref_id', 'receiving_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    ppa_ref_id = mapped_column('ppa_ref_id', BigInteger, nullable=False)
    usage_ref_id = mapped_column('usage_ref_id', BigInteger, nullable=False)
    passing_ref_id = mapped_column('passing_ref_id', BigInteger, nullable=False)
    rushing_ref_id = mapped_column('rushing_ref_id', BigInteger, nullable=False)
    receiving_ref_id = mapped_column('receiving_ref_id', BigInteger, nullable=False)
    ppa = relationship('PlayerSourceAvailability', foreign_keys=[ppa_ref_id])
    usage = relationship('PlayerSourceAvailability', foreign_keys=[usage_ref_id])
    passing = relationship('PreviewSectionPreviewKeyPlayerArray', foreign_keys=[passing_ref_id])
    rushing = relationship('PreviewSectionPreviewKeyPlayerArray', foreign_keys=[rushing_ref_id])
    receiving = relationship('PreviewSectionPreviewKeyPlayerArray', foreign_keys=[receiving_ref_id])


class PreviewKickerPaar(Base):
    __tablename__ = 'preview_kicker_paar'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_preview_kicker_paar_athlete_id_player'),
        Index('ix_preview_kicker_paar_athlete_id', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    year = mapped_column('year', Integer, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    athlete_name = mapped_column('athlete_name', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    paar = mapped_column('paar', Double, nullable=False)
    attempts = mapped_column('attempts', Integer, nullable=True)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class PreviewPlayerWepa(Base):
    __tablename__ = 'preview_player_wepa'
    __table_args__ = (
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_preview_player_wepa_athlete_id_player'),
        Index('ix_preview_player_wepa_athlete_id', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    year = mapped_column('year', Integer, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=False)
    athlete_name = mapped_column('athlete_name', Text, nullable=False)
    position = mapped_column('position', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    wepa = mapped_column('wepa', Double, nullable=False)
    plays = mapped_column('plays', Integer, nullable=True)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class PreviewSectionPreviewAdjustedTeamMetrics(Base):
    __tablename__ = 'preview_section_preview_adjusted_team_metrics'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_preview_adjusted_team_metrics_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_preview_adjusted_team_metrics_reason_enum'),
        ForeignKeyConstraint(['data_ref_id'], ['cfbd.preview_adjusted_team_metrics.cfbd_id'], name='fk_preview_section_preview_adjusted_team_metrics_data__c28ead70'),
        Index('ix_preview_section_preview_adjusted_team_metrics_data_ref_id', 'data_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)
    data_ref_id = mapped_column('data_ref_id', BigInteger, nullable=True)
    data = relationship('PreviewAdjustedTeamMetrics', foreign_keys=[data_ref_id])


class PreviewSectionPreviewBroadcastArray(Base):
    __tablename__ = 'preview_section_preview_broadcast_array'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_preview_broadcast_array_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_preview_broadcast_array_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PreviewSectionPreviewKeyPlayerArray(Base):
    __tablename__ = 'preview_section_preview_key_player_array'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_preview_key_player_array_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_preview_key_player_array_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PreviewSectionPreviewKickerPaarArray(Base):
    __tablename__ = 'preview_section_preview_kicker_paar_array'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_preview_kicker_paar_array_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_preview_kicker_paar_array_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PreviewSectionPreviewPlayerWepaArray(Base):
    __tablename__ = 'preview_section_preview_player_wepa_array'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_preview_player_wepa_array_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_preview_player_wepa_array_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PreviewSectionPreviewTeamStatistics(Base):
    __tablename__ = 'preview_section_preview_team_statistics'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_preview_team_statistics_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_preview_team_statistics_reason_enum'),
        ForeignKeyConstraint(['data_ref_id'], ['cfbd.preview_team_statistics.cfbd_id'], name='fk_preview_section_preview_team_statistics_data_ref_id_4e712094'),
        Index('ix_preview_section_preview_team_statistics_data_ref_id', 'data_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)
    data_ref_id = mapped_column('data_ref_id', BigInteger, nullable=True)
    data = relationship('PreviewTeamStatistics', foreign_keys=[data_ref_id])


class PreviewSectionRecentResultArray(Base):
    __tablename__ = 'preview_section_recent_result_array'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_recent_result_array_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_recent_result_array_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PreviewSectionSelectedOdds(Base):
    __tablename__ = 'preview_section_selected_odds'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_selected_odds_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_selected_odds_reason_enum'),
        ForeignKeyConstraint(['data_ref_id'], ['cfbd.selected_odds.cfbd_id'], name='fk_preview_section_selected_odds_data_ref_id_selected_odds'),
        Index('ix_preview_section_selected_odds_data_ref_id', 'data_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)
    data_ref_id = mapped_column('data_ref_id', BigInteger, nullable=True)
    data = relationship('SelectedOdds', foreign_keys=[data_ref_id])


class PreviewSectionSeriesHistory(Base):
    __tablename__ = 'preview_section_series_history'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_series_history_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_series_history_reason_enum'),
        ForeignKeyConstraint(['data_ref_id'], ['cfbd.series_history.cfbd_id'], name='fk_preview_section_series_history_data_ref_id_series_history'),
        Index('ix_preview_section_series_history_data_ref_id', 'data_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)
    data_ref_id = mapped_column('data_ref_id', BigInteger, nullable=True)
    data = relationship('SeriesHistory', foreign_keys=[data_ref_id])


class PreviewSectionTeamSeasonOverviewAtRatings(Base):
    __tablename__ = 'preview_section_team_season_overview_at_ratings'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_team_season_overview_at_ratings_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_team_season_overview_at_ratings_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PreviewSectionTeamSeasonOverviewAtRatingsData(Base):
    __tablename__ = 'preview_section_team_season_overview_at_ratings_data'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_team_season_overview_at_ratings.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_9066628f'),
        ForeignKeyConstraint(['srs_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_4c33a6fa'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_6bcf3ab5', 'parent_row_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_997f3dcf', 'srs_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    srs_ref_id = mapped_column('srs_ref_id', BigInteger, nullable=True)
    elo = mapped_column('elo', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionTeamSeasonOverviewAtRatings', foreign_keys=[parent_row_id])
    srs = relationship('TeamSeasonRankedRating', foreign_keys=[srs_ref_id])


class PreviewSectionTeamSeasonOverviewAtRatingsDataCore(Base):
    __tablename__ = 'preview_section_team_season_overview_at_ratings_data_core'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_team_season_overview_at_ratings_data.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_f64efb50'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_f1a70d92'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_a89e57d2'),
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_42fbd603'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_a8223f96', 'parent_row_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_493cfaec', 'defense_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_66e6539e', 'offense_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_ce7c1b64', 'overall_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionTeamSeasonOverviewAtRatingsData', foreign_keys=[parent_row_id])
    defense = relationship('TeamSeasonRankedRating', foreign_keys=[defense_ref_id])
    offense = relationship('TeamSeasonRankedRating', foreign_keys=[offense_ref_id])
    overall = relationship('TeamSeasonRankedRating', foreign_keys=[overall_ref_id])


class PreviewSectionTeamSeasonOverviewAtRatingsDataFpi(Base):
    __tablename__ = 'preview_section_team_season_overview_at_ratings_data_fpi'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_team_season_overview_at_ratings_data.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_b61824e3'),
        ForeignKeyConstraint(['special_teams_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_efe0e16c'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_1881bb35'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_6f2855d2'),
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_dee58681'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_ef10ce39', 'parent_row_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_12b598f0', 'special_teams_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_5899c786', 'defense_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_54be12e9', 'offense_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_68ba33ac', 'overall_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    special_teams_ref_id = mapped_column('special_teams_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionTeamSeasonOverviewAtRatingsData', foreign_keys=[parent_row_id])
    special_teams = relationship('TeamSeasonRankedRating', foreign_keys=[special_teams_ref_id])
    defense = relationship('TeamSeasonRankedRating', foreign_keys=[defense_ref_id])
    offense = relationship('TeamSeasonRankedRating', foreign_keys=[offense_ref_id])
    overall = relationship('TeamSeasonRankedRating', foreign_keys=[overall_ref_id])


class PreviewSectionTeamSeasonOverviewAtRatingsDataSp(Base):
    __tablename__ = 'preview_section_team_season_overview_at_ratings_data_sp'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_team_season_overview_at_ratings_data.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_87d91902'),
        ForeignKeyConstraint(['special_teams_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_b75573ad'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_558cb031'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_93ece66c'),
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_preview_section_team_season_overview_at_ratings_dat_0fe5cb87'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_503c4008', 'parent_row_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_1f9a7ca6', 'special_teams_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_55f929e8', 'defense_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_d2ff8d09', 'offense_ref_id'),
        Index('ix_preview_section_team_season_overview_at_ratings_dat_9d54c14f', 'overall_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    special_teams_ref_id = mapped_column('special_teams_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionTeamSeasonOverviewAtRatingsData', foreign_keys=[parent_row_id])
    special_teams = relationship('TeamSeasonRankedRating', foreign_keys=[special_teams_ref_id])
    defense = relationship('TeamSeasonRankedRating', foreign_keys=[defense_ref_id])
    offense = relationship('TeamSeasonRankedRating', foreign_keys=[offense_ref_id])
    overall = relationship('TeamSeasonRankedRating', foreign_keys=[overall_ref_id])


class PreviewSectionTeamSeasonOverviewAtRecord(Base):
    __tablename__ = 'preview_section_team_season_overview_at_record'
    __table_args__ = (
        CheckConstraint('"status" IN (\'available\', \'no_data\', \'unavailable\')', name='ck_preview_section_team_season_overview_at_record_status_enum'),
        CheckConstraint('"reason" IN (\'no_data\', \'no_results_yet\', \'source_error\', \'invalid_data\', NULL)', name='ck_preview_section_team_season_overview_at_record_reason_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    reason = mapped_column('reason', Text, nullable=True)
    assembled_at = mapped_column('assembled_at', DateTime(timezone=True), nullable=False)
    source_updated_at = mapped_column('source_updated_at', DateTime(timezone=True), nullable=True)


class PreviewSectionTeamSeasonOverviewAtRecordData(Base):
    __tablename__ = 'preview_section_team_season_overview_at_record_data'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.preview_section_team_season_overview_at_record.cfbd_id'], name='fk_preview_section_team_season_overview_at_record_data_62dcffaf'),
        Index('ix_preview_section_team_season_overview_at_record_data_410db922', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    ties = mapped_column('ties', Integer, nullable=False)
    losses = mapped_column('losses', Integer, nullable=False)
    wins = mapped_column('wins', Integer, nullable=False)
    games = mapped_column('games', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('PreviewSectionTeamSeasonOverviewAtRecord', foreign_keys=[parent_row_id])


class PreviewTeamIdentity(Base):
    __tablename__ = 'preview_team_identity'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_preview_team_identity_classification_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    name = mapped_column('name', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    conference_abbreviation = mapped_column('conference_abbreviation', Text, nullable=True)
    classification = mapped_column('classification', Text, nullable=True)
    points = mapped_column('points', Integer, nullable=True)


class PreviewTeamStatistics(Base):
    __tablename__ = 'preview_team_statistics'
    __table_args__ = (
        ForeignKeyConstraint(['stat_rankings_ref_id'], ['cfbd.team_season_stat_rankings.cfbd_id'], name='fk_preview_team_statistics_stat_rankings_ref_id_team_s_bce7de62'),
        ForeignKeyConstraint(['advanced_ref_id'], ['cfbd.team_season_advanced_stats.cfbd_id'], name='fk_preview_team_statistics_advanced_ref_id_team_season_6c5276b2'),
        ForeignKeyConstraint(['passing_ref_id'], ['cfbd.team_passing_season.cfbd_id'], name='fk_preview_team_statistics_passing_ref_id_team_passing_season'),
        ForeignKeyConstraint(['rushing_ref_id'], ['cfbd.team_rushing_season.cfbd_id'], name='fk_preview_team_statistics_rushing_ref_id_team_rushing_season'),
        Index('ix_preview_team_statistics_stat_rankings_ref_id', 'stat_rankings_ref_id'),
        Index('ix_preview_team_statistics_advanced_ref_id', 'advanced_ref_id'),
        Index('ix_preview_team_statistics_passing_ref_id', 'passing_ref_id'),
        Index('ix_preview_team_statistics_rushing_ref_id', 'rushing_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    stat_rankings_ref_id = mapped_column('stat_rankings_ref_id', BigInteger, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    is_previous_season = mapped_column('is_previous_season', Boolean, nullable=False)
    advanced_ref_id = mapped_column('advanced_ref_id', BigInteger, nullable=False)
    passing_ref_id = mapped_column('passing_ref_id', BigInteger, nullable=True)
    rushing_ref_id = mapped_column('rushing_ref_id', BigInteger, nullable=True)
    stat_rankings = relationship('TeamSeasonStatRankings', foreign_keys=[stat_rankings_ref_id])
    advanced = relationship('TeamSeasonAdvancedStats', foreign_keys=[advanced_ref_id])
    passing = relationship('TeamPassingSeason', foreign_keys=[passing_ref_id])
    rushing = relationship('TeamRushingSeason', foreign_keys=[rushing_ref_id])


class PreviewVenue(Base):
    __tablename__ = 'preview_venue'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    name = mapped_column('name', Text, nullable=True)
    city = mapped_column('city', Text, nullable=True)
    state = mapped_column('state', Text, nullable=True)


class Provider(Base):
    __tablename__ = 'provider'
    __table_args__ = (
        PrimaryKeyConstraint('provider_id', name='pk_provider_provider_id'),
        CheckConstraint('"name" IN (\'DraftKings\', \'Bovada\')', name='ck_provider_name_enum'),
        {'schema': 'cfbd'},
    )
    provider_id = mapped_column('provider_id', Integer, nullable=False)
    name = mapped_column('name', Text, nullable=False)


class PuntingPlay(Base):
    __tablename__ = 'punting_play'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_punting_play_season_type_enum'),
        CheckConstraint('"parse_status" IN (\'complete\', \'partial\')', name='ck_punting_play_parse_status_enum'),
        ForeignKeyConstraint(['clock_ref_id'], ['cfbd.punting_play_clock.cfbd_id'], name='fk_punting_play_clock_ref_id_punting_play_clock'),
        ForeignKeyConstraint(['punter_id'], ['cfbd.player.id'], name='fk_punting_play_punter_id_player'),
        ForeignKeyConstraint(['receiver_id'], ['cfbd.player.id'], name='fk_punting_play_receiver_id_player'),
        ForeignKeyConstraint(['returner_id'], ['cfbd.player.id'], name='fk_punting_play_returner_id_player'),
        ForeignKeyConstraint(['blocker_id'], ['cfbd.player.id'], name='fk_punting_play_blocker_id_player'),
        Index('ix_punting_play_clock_ref_id', 'clock_ref_id'),
        Index('ix_punting_play_punter_id', 'punter_id'),
        Index('ix_punting_play_receiver_id', 'receiver_id'),
        Index('ix_punting_play_returner_id', 'returner_id'),
        Index('ix_punting_play_blocker_id', 'blocker_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    play_id = mapped_column('play_id', Text, nullable=False)
    drive_id = mapped_column('drive_id', Text, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    punting_team_id = mapped_column('punting_team_id', Integer, nullable=False)
    punting_team = mapped_column('punting_team', Text, nullable=False)
    punting_conference = mapped_column('punting_conference', Text, nullable=True)
    receiving_team_id = mapped_column('receiving_team_id', Integer, nullable=False)
    receiving_team = mapped_column('receiving_team', Text, nullable=False)
    receiving_conference = mapped_column('receiving_conference', Text, nullable=True)
    period = mapped_column('period', Integer, nullable=False)
    clock_ref_id = mapped_column('clock_ref_id', BigInteger, nullable=False)
    down = mapped_column('down', Integer, nullable=False)
    distance = mapped_column('distance', Integer, nullable=True)
    play_type = mapped_column('play_type', Text, nullable=False)
    play_text = mapped_column('play_text', Text, nullable=True)
    punter_id = mapped_column('punter_id', Text, nullable=True)
    punter = mapped_column('punter', Text, nullable=True)
    receiver_id = mapped_column('receiver_id', Text, nullable=True)
    receiver = mapped_column('receiver', Text, nullable=True)
    returner_id = mapped_column('returner_id', Text, nullable=True)
    returner = mapped_column('returner', Text, nullable=True)
    blocker_id = mapped_column('blocker_id', Text, nullable=True)
    blocker = mapped_column('blocker', Text, nullable=True)
    counts_as_punt = mapped_column('counts_as_punt', Boolean, nullable=True)
    counts_as_return = mapped_column('counts_as_return', Boolean, nullable=True)
    start_yards_to_goal = mapped_column('start_yards_to_goal', Integer, nullable=True)
    punt_yards = mapped_column('punt_yards', Integer, nullable=True)
    return_yards = mapped_column('return_yards', Integer, nullable=True)
    returner_yards = mapped_column('returner_yards', Integer, nullable=True)
    net_punt_yards = mapped_column('net_punt_yards', Integer, nullable=True)
    kick_end_yardline = mapped_column('kick_end_yardline', Integer, nullable=True)
    end_yardline = mapped_column('end_yardline', Integer, nullable=True)
    is_touchback = mapped_column('is_touchback', Boolean, nullable=True)
    is_fair_catch = mapped_column('is_fair_catch', Boolean, nullable=True)
    is_out_of_bounds = mapped_column('is_out_of_bounds', Boolean, nullable=True)
    is_downed = mapped_column('is_downed', Boolean, nullable=True)
    is_blocked = mapped_column('is_blocked', Boolean, nullable=True)
    is_muffed = mapped_column('is_muffed', Boolean, nullable=True)
    is_return_touchdown = mapped_column('is_return_touchdown', Boolean, nullable=True)
    is_receiving_team_turnover = mapped_column('is_receiving_team_turnover', Boolean, nullable=True)
    has_penalty = mapped_column('has_penalty', Boolean, nullable=True)
    parse_status = mapped_column('parse_status', Text, nullable=False)
    clock = relationship('PuntingPlayClock', foreign_keys=[clock_ref_id])
    punter_2 = relationship('Player', foreign_keys=[punter_id])
    receiver_2 = relationship('Player', foreign_keys=[receiver_id])
    returner_2 = relationship('Player', foreign_keys=[returner_id])
    blocker_2 = relationship('Player', foreign_keys=[blocker_id])


class PuntingPlayClock(Base):
    __tablename__ = 'punting_play_clock'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    minutes = mapped_column('minutes', Integer, nullable=False)
    seconds = mapped_column('seconds', Integer, nullable=False)


class RecentResult(Base):
    __tablename__ = 'recent_result'
    __table_args__ = (
        CheckConstraint('"home_away" IN (\'home\', \'away\')', name='ck_recent_result_home_away_enum'),
        CheckConstraint('"result" IN (\'win\', \'loss\', \'tie\', \'unknown\')', name='ck_recent_result_result_enum'),
        ForeignKeyConstraint(['venue_ref_id'], ['cfbd.preview_venue.cfbd_id'], name='fk_recent_result_venue_ref_id_preview_venue'),
        Index('ix_recent_result_venue_ref_id', 'venue_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    home_away = mapped_column('home_away', Text, nullable=False)
    neutral_site = mapped_column('neutral_site', Boolean, nullable=False)
    venue_ref_id = mapped_column('venue_ref_id', BigInteger, nullable=True)
    team_points = mapped_column('team_points', Integer, nullable=True)
    opponent_points = mapped_column('opponent_points', Integer, nullable=True)
    result = mapped_column('result', Text, nullable=False)
    venue = relationship('PreviewVenue', foreign_keys=[venue_ref_id])


class RecentResultOpponent(Base):
    __tablename__ = 'recent_result_opponent'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.recent_result.cfbd_id'], name='fk_recent_result_opponent_parent_row_id_recent_result'),
        Index('ix_recent_result_opponent_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    name = mapped_column('name', Text, nullable=False)
    id = mapped_column('id', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('RecentResult', foreign_keys=[parent_row_id])


class RecordStatMetricKeyTeamStatRankOrNull(Base):
    __tablename__ = 'record_stat_metric_key_team_stat_rank_or_null'
    __table_args__ = (
        ForeignKeyConstraint(['ppa_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_ppa_r_da644c8d'),
        ForeignKeyConstraint(['success_rate_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_succe_caa19b06'),
        ForeignKeyConstraint(['explosiveness_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_explo_fcddfb04'),
        ForeignKeyConstraint(['standard_downs_success_rate_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_stand_5217b246'),
        ForeignKeyConstraint(['passing_downs_success_rate_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_passi_02376890'),
        ForeignKeyConstraint(['passing_plays_ppa_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_passi_09ca22d8'),
        ForeignKeyConstraint(['rushing_plays_ppa_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_rushi_ec519e85'),
        ForeignKeyConstraint(['passing_plays_explosiveness_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_passi_a059331e'),
        ForeignKeyConstraint(['rushing_plays_explosiveness_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_rushi_d9384b45'),
        ForeignKeyConstraint(['line_yards_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_line__1c35517e'),
        ForeignKeyConstraint(['second_level_yards_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_secon_1e812ec2'),
        ForeignKeyConstraint(['open_field_yards_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_open__63e7e42e'),
        ForeignKeyConstraint(['stuff_rate_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_stuff_ccfe6454'),
        ForeignKeyConstraint(['power_success_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_power_cd2f9ca2'),
        ForeignKeyConstraint(['havoc_total_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_havoc_397034c2'),
        ForeignKeyConstraint(['havoc_front_seven_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_havoc_2408e508'),
        ForeignKeyConstraint(['havoc_db_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_havoc_a724e6e1'),
        ForeignKeyConstraint(['points_per_opportunity_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_point_16c7fa0b'),
        ForeignKeyConstraint(['field_position_average_start_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_field_dd13d4c5'),
        ForeignKeyConstraint(['field_position_average_predicted_points_ref_id'], ['cfbd.team_stat_rank.cfbd_id'], name='fk_record_stat_metric_key_team_stat_rank_or_null_field_16d9e897'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_ppa_ref_id', 'ppa_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_succe_f4bc8038', 'success_rate_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_explo_ea7e24e9', 'explosiveness_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_stand_fade8ca8', 'standard_downs_success_rate_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_passi_d3043031', 'passing_downs_success_rate_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_passi_83ef1e95', 'passing_plays_ppa_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_rushi_91474cc1', 'rushing_plays_ppa_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_passi_6c044bac', 'passing_plays_explosiveness_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_rushi_c6cf5541', 'rushing_plays_explosiveness_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_line__e4d1bd6e', 'line_yards_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_secon_1dfc0bbc', 'second_level_yards_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_open__c5c5176f', 'open_field_yards_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_stuff_6c2eed5e', 'stuff_rate_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_power_516b90a9', 'power_success_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_havoc_1a63c9ea', 'havoc_total_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_havoc_7bf9db03', 'havoc_front_seven_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_havoc_e5832e6c', 'havoc_db_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_point_c8859592', 'points_per_opportunity_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_field_0b4ccd10', 'field_position_average_start_ref_id'),
        Index('ix_record_stat_metric_key_team_stat_rank_or_null_field_64e1aa96', 'field_position_average_predicted_points_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    ppa_ref_id = mapped_column('ppa_ref_id', BigInteger, nullable=False)
    success_rate_ref_id = mapped_column('success_rate_ref_id', BigInteger, nullable=False)
    explosiveness_ref_id = mapped_column('explosiveness_ref_id', BigInteger, nullable=False)
    standard_downs_success_rate_ref_id = mapped_column('standard_downs_success_rate_ref_id', BigInteger, nullable=False)
    passing_downs_success_rate_ref_id = mapped_column('passing_downs_success_rate_ref_id', BigInteger, nullable=False)
    passing_plays_ppa_ref_id = mapped_column('passing_plays_ppa_ref_id', BigInteger, nullable=False)
    rushing_plays_ppa_ref_id = mapped_column('rushing_plays_ppa_ref_id', BigInteger, nullable=False)
    passing_plays_explosiveness_ref_id = mapped_column('passing_plays_explosiveness_ref_id', BigInteger, nullable=False)
    rushing_plays_explosiveness_ref_id = mapped_column('rushing_plays_explosiveness_ref_id', BigInteger, nullable=False)
    line_yards_ref_id = mapped_column('line_yards_ref_id', BigInteger, nullable=False)
    second_level_yards_ref_id = mapped_column('second_level_yards_ref_id', BigInteger, nullable=False)
    open_field_yards_ref_id = mapped_column('open_field_yards_ref_id', BigInteger, nullable=False)
    stuff_rate_ref_id = mapped_column('stuff_rate_ref_id', BigInteger, nullable=False)
    power_success_ref_id = mapped_column('power_success_ref_id', BigInteger, nullable=False)
    havoc_total_ref_id = mapped_column('havoc_total_ref_id', BigInteger, nullable=False)
    havoc_front_seven_ref_id = mapped_column('havoc_front_seven_ref_id', BigInteger, nullable=False)
    havoc_db_ref_id = mapped_column('havoc_db_ref_id', BigInteger, nullable=False)
    points_per_opportunity_ref_id = mapped_column('points_per_opportunity_ref_id', BigInteger, nullable=False)
    field_position_average_start_ref_id = mapped_column('field_position_average_start_ref_id', BigInteger, nullable=False)
    field_position_average_predicted_points_ref_id = mapped_column('field_position_average_predicted_points_ref_id', BigInteger, nullable=False)
    ppa = relationship('TeamStatRank', foreign_keys=[ppa_ref_id])
    success_rate = relationship('TeamStatRank', foreign_keys=[success_rate_ref_id])
    explosiveness = relationship('TeamStatRank', foreign_keys=[explosiveness_ref_id])
    standard_downs_success_rate = relationship('TeamStatRank', foreign_keys=[standard_downs_success_rate_ref_id])
    passing_downs_success_rate = relationship('TeamStatRank', foreign_keys=[passing_downs_success_rate_ref_id])
    passing_plays_ppa = relationship('TeamStatRank', foreign_keys=[passing_plays_ppa_ref_id])
    rushing_plays_ppa = relationship('TeamStatRank', foreign_keys=[rushing_plays_ppa_ref_id])
    passing_plays_explosiveness = relationship('TeamStatRank', foreign_keys=[passing_plays_explosiveness_ref_id])
    rushing_plays_explosiveness = relationship('TeamStatRank', foreign_keys=[rushing_plays_explosiveness_ref_id])
    line_yards = relationship('TeamStatRank', foreign_keys=[line_yards_ref_id])
    second_level_yards = relationship('TeamStatRank', foreign_keys=[second_level_yards_ref_id])
    open_field_yards = relationship('TeamStatRank', foreign_keys=[open_field_yards_ref_id])
    stuff_rate = relationship('TeamStatRank', foreign_keys=[stuff_rate_ref_id])
    power_success = relationship('TeamStatRank', foreign_keys=[power_success_ref_id])
    havoc_total = relationship('TeamStatRank', foreign_keys=[havoc_total_ref_id])
    havoc_front_seven = relationship('TeamStatRank', foreign_keys=[havoc_front_seven_ref_id])
    havoc_db = relationship('TeamStatRank', foreign_keys=[havoc_db_ref_id])
    points_per_opportunity = relationship('TeamStatRank', foreign_keys=[points_per_opportunity_ref_id])
    field_position_average_start = relationship('TeamStatRank', foreign_keys=[field_position_average_start_ref_id])
    field_position_average_predicted_points = relationship('TeamStatRank', foreign_keys=[field_position_average_predicted_points_ref_id])


class Recruit(Base):
    __tablename__ = 'recruit'
    __table_args__ = (
        CheckConstraint('"recruit_type" IN (\'JUCO\', \'PrepSchool\', \'HighSchool\')', name='ck_recruit_recruit_type_enum'),
        ForeignKeyConstraint(['athlete_id'], ['cfbd.player.id'], name='fk_recruit_athlete_id_player'),
        Index('ix_recruit_athlete_id', 'athlete_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Text, nullable=False)
    athlete_id = mapped_column('athlete_id', Text, nullable=True)
    recruit_type = mapped_column('recruit_type', Text, nullable=False)
    year = mapped_column('year', Integer, nullable=False)
    ranking = mapped_column('ranking', Integer, nullable=True)
    name = mapped_column('name', Text, nullable=False)
    school = mapped_column('school', Text, nullable=True)
    committed_to = mapped_column('committed_to', Text, nullable=True)
    position = mapped_column('position', Text, nullable=True)
    height = mapped_column('height', Double, nullable=True)
    weight = mapped_column('weight', Integer, nullable=True)
    stars = mapped_column('stars', Integer, nullable=True)
    rating = mapped_column('rating', Double, nullable=True)
    city = mapped_column('city', Text, nullable=True)
    state_province = mapped_column('state_province', Text, nullable=True)
    country = mapped_column('country', Text, nullable=True)
    athlete = relationship('Player', foreign_keys=[athlete_id])


class RecruitHometownInfo(Base):
    __tablename__ = 'recruit_hometown_info'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.recruit.cfbd_id'], name='fk_recruit_hometown_info_parent_row_id_recruit'),
        Index('ix_recruit_hometown_info_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    fips_code = mapped_column('fips_code', Text, nullable=True)
    longitude = mapped_column('longitude', Double, nullable=True)
    latitude = mapped_column('latitude', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('Recruit', foreign_keys=[parent_row_id])


class ReturningProduction(Base):
    __tablename__ = 'returning_production'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    total_passing_ppa = mapped_column('total_passing_ppa', Double, nullable=False)
    total_receiving_ppa = mapped_column('total_receiving_ppa', Double, nullable=False)
    total_rushing_ppa = mapped_column('total_rushing_ppa', Double, nullable=False)
    percent_ppa = mapped_column('percent_ppa', Double, nullable=False)
    percent_passing_ppa = mapped_column('percent_passing_ppa', Double, nullable=False)
    percent_receiving_ppa = mapped_column('percent_receiving_ppa', Double, nullable=False)
    percent_rushing_ppa = mapped_column('percent_rushing_ppa', Double, nullable=False)
    usage = mapped_column('usage', Double, nullable=False)
    passing_usage = mapped_column('passing_usage', Double, nullable=False)
    receiving_usage = mapped_column('receiving_usage', Double, nullable=False)
    rushing_usage = mapped_column('rushing_usage', Double, nullable=False)


class RosterPlayer(Base):
    __tablename__ = 'roster_player'
    __table_args__ = (
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_roster_player_id_player'),
        Index('ix_roster_player_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Text, nullable=False)
    first_name = mapped_column('first_name', Text, nullable=False)
    last_name = mapped_column('last_name', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    height = mapped_column('height', Double, nullable=True)
    weight = mapped_column('weight', Integer, nullable=True)
    jersey = mapped_column('jersey', Integer, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    position = mapped_column('position', Text, nullable=True)
    home_city = mapped_column('home_city', Text, nullable=True)
    home_state = mapped_column('home_state', Text, nullable=True)
    home_country = mapped_column('home_country', Text, nullable=True)
    home_latitude = mapped_column('home_latitude', Double, nullable=True)
    home_longitude = mapped_column('home_longitude', Double, nullable=True)
    home_county_fips = mapped_column('home_county_fips', Text, nullable=True)
    player = relationship('Player', foreign_keys=[id])


class RosterPlayerRecruitIds(Base):
    __tablename__ = 'roster_player_recruit_ids'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_roster_player_recruit_ids_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.roster_player.cfbd_id'], name='fk_roster_player_recruit_ids_parent_row_id_roster_player'),
        Index('ix_roster_player_recruit_ids_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Text, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('RosterPlayer', foreign_keys=[parent_row_id])


class RushingDirectionProduction(Base):
    __tablename__ = 'rushing_direction_production'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    carries = mapped_column('carries', Integer, nullable=False)
    yards = mapped_column('yards', Integer, nullable=False)
    yards_per_carry = mapped_column('yards_per_carry', Double, nullable=False)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)


class RushingPlay(Base):
    __tablename__ = 'rushing_play'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_rushing_play_season_type_enum'),
        CheckConstraint('"rush_direction" IN (\'left\', \'middle\', \'right\')', name='ck_rushing_play_rush_direction_enum'),
        CheckConstraint('"attribution_status" IN (\'individual\', \'team\', \'multi_carrier\', \'unmatched\', \'ambiguous\', \'conflict\', \'unlinked\')', name='ck_rushing_play_attribution_status_enum'),
        CheckConstraint('"parse_status" IN (\'complete\', \'partial\', \'invalid\')', name='ck_rushing_play_parse_status_enum'),
        ForeignKeyConstraint(['clock_ref_id'], ['cfbd.rushing_play_clock.cfbd_id'], name='fk_rushing_play_clock_ref_id_rushing_play_clock'),
        ForeignKeyConstraint(['rusher_id'], ['cfbd.player.id'], name='fk_rushing_play_rusher_id_player'),
        Index('ix_rushing_play_clock_ref_id', 'clock_ref_id'),
        Index('ix_rushing_play_rusher_id', 'rusher_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    play_id = mapped_column('play_id', Text, nullable=False)
    drive_id = mapped_column('drive_id', Text, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    offense_id = mapped_column('offense_id', Integer, nullable=False)
    offense = mapped_column('offense', Text, nullable=False)
    offense_conference = mapped_column('offense_conference', Text, nullable=True)
    defense_id = mapped_column('defense_id', Integer, nullable=False)
    defense = mapped_column('defense', Text, nullable=False)
    defense_conference = mapped_column('defense_conference', Text, nullable=True)
    period = mapped_column('period', Integer, nullable=False)
    clock_ref_id = mapped_column('clock_ref_id', BigInteger, nullable=False)
    down = mapped_column('down', Integer, nullable=False)
    distance = mapped_column('distance', Integer, nullable=False)
    play_text = mapped_column('play_text', Text, nullable=True)
    start_yardline = mapped_column('start_yardline', Integer, nullable=False)
    start_yards_to_goal = mapped_column('start_yards_to_goal', Integer, nullable=True)
    rusher_id = mapped_column('rusher_id', Text, nullable=True)
    rusher = mapped_column('rusher', Text, nullable=True)
    rush_direction = mapped_column('rush_direction', Text, nullable=True)
    rushing_yards = mapped_column('rushing_yards', Integer, nullable=True)
    rusher_yards = mapped_column('rusher_yards', Integer, nullable=True)
    is_rushing_touchdown = mapped_column('is_rushing_touchdown', Boolean, nullable=True)
    is_sack = mapped_column('is_sack', Boolean, nullable=False)
    is_kneel = mapped_column('is_kneel', Boolean, nullable=False)
    is_team_rush = mapped_column('is_team_rush', Boolean, nullable=False)
    attribution_status = mapped_column('attribution_status', Text, nullable=False)
    direction_analysis_eligible = mapped_column('direction_analysis_eligible', Boolean, nullable=False)
    parse_status = mapped_column('parse_status', Text, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=True)
    success = mapped_column('success', Boolean, nullable=True)
    clock = relationship('RushingPlayClock', foreign_keys=[clock_ref_id])
    rusher_2 = relationship('Player', foreign_keys=[rusher_id])


class RushingPlayClock(Base):
    __tablename__ = 'rushing_play_clock'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    minutes = mapped_column('minutes', Integer, nullable=False)
    seconds = mapped_column('seconds', Integer, nullable=False)


class ScheduleGame(Base):
    __tablename__ = 'schedule_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\', \'preseason\')', name='ck_schedule_game_season_type_enum'),
        CheckConstraint('"status" IN (\'scheduled\', \'in_progress\', \'completed\')', name='ck_schedule_game_status_enum'),
        CheckConstraint('"watchability_score" >= 0', name='ck_schedule_game_watchability_score_minimum'),
        CheckConstraint('"watchability_score" <= 100', name='ck_schedule_game_watchability_score_maximum'),
        ForeignKeyConstraint(['venue_ref_id'], ['cfbd.preview_venue.cfbd_id'], name='fk_schedule_game_venue_ref_id_preview_venue'),
        ForeignKeyConstraint(['home_team_ref_id'], ['cfbd.preview_team_identity.cfbd_id'], name='fk_schedule_game_home_team_ref_id_preview_team_identity'),
        ForeignKeyConstraint(['away_team_ref_id'], ['cfbd.preview_team_identity.cfbd_id'], name='fk_schedule_game_away_team_ref_id_preview_team_identity'),
        ForeignKeyConstraint(['playoff_ref_id'], ['cfbd.game_playoff.cfbd_id'], name='fk_schedule_game_playoff_ref_id_game_playoff'),
        ForeignKeyConstraint(['broadcasts_ref_id'], ['cfbd.preview_section_preview_broadcast_array.cfbd_id'], name='fk_schedule_game_broadcasts_ref_id_preview_section_pre_c0d5760e'),
        ForeignKeyConstraint(['odds_ref_id'], ['cfbd.preview_section_selected_odds.cfbd_id'], name='fk_schedule_game_odds_ref_id_preview_section_selected_odds'),
        Index('ix_schedule_game_venue_ref_id', 'venue_ref_id'),
        Index('ix_schedule_game_home_team_ref_id', 'home_team_ref_id'),
        Index('ix_schedule_game_away_team_ref_id', 'away_team_ref_id'),
        Index('ix_schedule_game_playoff_ref_id', 'playoff_ref_id'),
        Index('ix_schedule_game_broadcasts_ref_id', 'broadcasts_ref_id'),
        Index('ix_schedule_game_odds_ref_id', 'odds_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=True)
    start_time_tbd = mapped_column('start_time_tbd', Boolean, nullable=True)
    status = mapped_column('status', Text, nullable=False)
    status_checked_at = mapped_column('status_checked_at', DateTime(timezone=True), nullable=False)
    neutral_site = mapped_column('neutral_site', Boolean, nullable=False)
    conference_game = mapped_column('conference_game', Boolean, nullable=True)
    venue_ref_id = mapped_column('venue_ref_id', BigInteger, nullable=True)
    home_team_ref_id = mapped_column('home_team_ref_id', BigInteger, nullable=False)
    away_team_ref_id = mapped_column('away_team_ref_id', BigInteger, nullable=False)
    playoff_ref_id = mapped_column('playoff_ref_id', BigInteger, nullable=True)
    broadcasts_ref_id = mapped_column('broadcasts_ref_id', BigInteger, nullable=False)
    odds_ref_id = mapped_column('odds_ref_id', BigInteger, nullable=False)
    watchability_score = mapped_column('watchability_score', Double, nullable=True)
    venue = relationship('PreviewVenue', foreign_keys=[venue_ref_id])
    home_team = relationship('PreviewTeamIdentity', foreign_keys=[home_team_ref_id])
    away_team = relationship('PreviewTeamIdentity', foreign_keys=[away_team_ref_id])
    playoff = relationship('GamePlayoff', foreign_keys=[playoff_ref_id])
    broadcasts = relationship('PreviewSectionPreviewBroadcastArray', foreign_keys=[broadcasts_ref_id])
    odds = relationship('PreviewSectionSelectedOdds', foreign_keys=[odds_ref_id])


class ScheduleWindow(Base):
    __tablename__ = 'schedule_window'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\')', name='ck_schedule_window_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    end_date = mapped_column('end_date', DateTime(timezone=True), nullable=False)


class ScoreboardGame(Base):
    __tablename__ = 'scoreboard_game'
    __table_args__ = (
        CheckConstraint('"status" IN (\'scheduled\', \'in_progress\', \'completed\')', name='ck_scoreboard_game_status_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    start_time_tbd = mapped_column('start_time_tbd', Boolean, nullable=False)
    tv = mapped_column('tv', Text, nullable=True)
    neutral_site = mapped_column('neutral_site', Boolean, nullable=False)
    conference_game = mapped_column('conference_game', Boolean, nullable=False)
    status = mapped_column('status', Text, nullable=False)
    period = mapped_column('period', Integer, nullable=True)
    clock = mapped_column('clock', Text, nullable=True)
    situation = mapped_column('situation', Text, nullable=True)
    possession = mapped_column('possession', Text, nullable=True)
    last_play = mapped_column('last_play', Text, nullable=True)


class ScoreboardGameAwayTeam(Base):
    __tablename__ = 'scoreboard_game_away_team'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_scoreboard_game_away_team_classification_enum'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.scoreboard_game.cfbd_id'], name='fk_scoreboard_game_away_team_parent_row_id_scoreboard_game'),
        Index('ix_scoreboard_game_away_team_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    win_probability = mapped_column('win_probability', Double, nullable=True)
    points = mapped_column('points', Integer, nullable=True)
    classification = mapped_column('classification', Text, nullable=True)
    conference = mapped_column('conference', Text, nullable=True)
    name = mapped_column('name', Text, nullable=False)
    id = mapped_column('id', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ScoreboardGame', foreign_keys=[parent_row_id])


class ScoreboardGameAwayTeamLineScores(Base):
    __tablename__ = 'scoreboard_game_away_team_line_scores'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_scoreboard_game_away_team_line_scores_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.scoreboard_game_away_team.cfbd_id'], name='fk_scoreboard_game_away_team_line_scores_parent_row_id_26fc0055'),
        Index('ix_scoreboard_game_away_team_line_scores_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('ScoreboardGameAwayTeam', foreign_keys=[parent_row_id])


class ScoreboardGameBetting(Base):
    __tablename__ = 'scoreboard_game_betting'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.scoreboard_game.cfbd_id'], name='fk_scoreboard_game_betting_parent_row_id_scoreboard_game'),
        Index('ix_scoreboard_game_betting_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    away_moneyline = mapped_column('away_moneyline', Double, nullable=True)
    home_moneyline = mapped_column('home_moneyline', Double, nullable=True)
    over_under = mapped_column('over_under', Double, nullable=True)
    spread = mapped_column('spread', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ScoreboardGame', foreign_keys=[parent_row_id])


class ScoreboardGameHomeTeam(Base):
    __tablename__ = 'scoreboard_game_home_team'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_scoreboard_game_home_team_classification_enum'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.scoreboard_game.cfbd_id'], name='fk_scoreboard_game_home_team_parent_row_id_scoreboard_game'),
        Index('ix_scoreboard_game_home_team_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    win_probability = mapped_column('win_probability', Double, nullable=True)
    points = mapped_column('points', Integer, nullable=True)
    classification = mapped_column('classification', Text, nullable=True)
    conference = mapped_column('conference', Text, nullable=True)
    name = mapped_column('name', Text, nullable=False)
    id = mapped_column('id', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ScoreboardGame', foreign_keys=[parent_row_id])


class ScoreboardGameHomeTeamLineScores(Base):
    __tablename__ = 'scoreboard_game_home_team_line_scores'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_scoreboard_game_home_team_line_scores_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.scoreboard_game_home_team.cfbd_id'], name='fk_scoreboard_game_home_team_line_scores_parent_row_id_3fe3fe31'),
        Index('ix_scoreboard_game_home_team_line_scores_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('ScoreboardGameHomeTeam', foreign_keys=[parent_row_id])


class ScoreboardGameVenue(Base):
    __tablename__ = 'scoreboard_game_venue'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.scoreboard_game.cfbd_id'], name='fk_scoreboard_game_venue_parent_row_id_scoreboard_game'),
        Index('ix_scoreboard_game_venue_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    state = mapped_column('state', Text, nullable=True)
    city = mapped_column('city', Text, nullable=True)
    name = mapped_column('name', Text, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ScoreboardGame', foreign_keys=[parent_row_id])


class ScoreboardGameWeather(Base):
    __tablename__ = 'scoreboard_game_weather'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.scoreboard_game.cfbd_id'], name='fk_scoreboard_game_weather_parent_row_id_scoreboard_game'),
        Index('ix_scoreboard_game_weather_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    wind_direction = mapped_column('wind_direction', Double, nullable=True)
    wind_speed = mapped_column('wind_speed', Double, nullable=True)
    description = mapped_column('description', Text, nullable=True)
    temperature = mapped_column('temperature', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('ScoreboardGame', foreign_keys=[parent_row_id])


class SelectedOdds(Base):
    __tablename__ = 'selected_odds'
    __table_args__ = (
        CheckConstraint('"provider" IN (\'DraftKings\', \'Bovada\')', name='ck_selected_odds_provider_enum'),
        ForeignKeyConstraint(['provider_id'], ['cfbd.provider.provider_id'], name='fk_selected_odds_provider_id_provider'),
        Index('ix_selected_odds_provider_id', 'provider_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    provider_id = mapped_column('provider_id', Integer, nullable=False)
    provider = mapped_column('provider', Text, nullable=False)
    spread = mapped_column('spread', Double, nullable=True)
    over_under = mapped_column('over_under', Double, nullable=True)
    home_moneyline = mapped_column('home_moneyline', Double, nullable=True)
    away_moneyline = mapped_column('away_moneyline', Double, nullable=True)
    provider_2 = relationship('Provider', foreign_keys=[provider_id])


class SeriesHistory(Base):
    __tablename__ = 'series_history'
    __table_args__ = (
        ForeignKeyConstraint(['latest_meeting_ref_id'], ['cfbd.series_meeting.cfbd_id'], name='fk_series_history_latest_meeting_ref_id_series_meeting'),
        Index('ix_series_history_latest_meeting_ref_id', 'latest_meeting_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    home_team_id = mapped_column('home_team_id', Integer, nullable=False)
    away_team_id = mapped_column('away_team_id', Integer, nullable=False)
    meetings = mapped_column('meetings', Integer, nullable=False)
    known_results = mapped_column('known_results', Integer, nullable=False)
    unknown_results = mapped_column('unknown_results', Integer, nullable=False)
    home_wins = mapped_column('home_wins', Integer, nullable=False)
    away_wins = mapped_column('away_wins', Integer, nullable=False)
    ties = mapped_column('ties', Integer, nullable=False)
    first_season = mapped_column('first_season', Integer, nullable=True)
    last_season = mapped_column('last_season', Integer, nullable=True)
    latest_meeting_ref_id = mapped_column('latest_meeting_ref_id', BigInteger, nullable=True)
    latest_meeting = relationship('SeriesMeeting', foreign_keys=[latest_meeting_ref_id])


class SeriesHistoryStreak(Base):
    __tablename__ = 'series_history_streak'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.series_history.cfbd_id'], name='fk_series_history_streak_parent_row_id_series_history'),
        Index('ix_series_history_streak_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    wins = mapped_column('wins', Double, nullable=False)
    team_id = mapped_column('team_id', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('SeriesHistory', foreign_keys=[parent_row_id])


class SeriesMeeting(Base):
    __tablename__ = 'series_meeting'
    __table_args__ = (
        CheckConstraint('"result" IN (\'win\', \'tie\', \'unknown\')', name='ck_series_meeting_result_enum'),
        ForeignKeyConstraint(['venue_ref_id'], ['cfbd.preview_venue.cfbd_id'], name='fk_series_meeting_venue_ref_id_preview_venue'),
        Index('ix_series_meeting_venue_ref_id', 'venue_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    start_date = mapped_column('start_date', DateTime(timezone=True), nullable=False)
    home_team_id = mapped_column('home_team_id', Integer, nullable=False)
    home_team = mapped_column('home_team', Text, nullable=False)
    away_team_id = mapped_column('away_team_id', Integer, nullable=False)
    away_team = mapped_column('away_team', Text, nullable=False)
    neutral_site = mapped_column('neutral_site', Boolean, nullable=False)
    venue_ref_id = mapped_column('venue_ref_id', BigInteger, nullable=True)
    home_points = mapped_column('home_points', Integer, nullable=True)
    away_points = mapped_column('away_points', Integer, nullable=True)
    winner_team_id = mapped_column('winner_team_id', Integer, nullable=True)
    result = mapped_column('result', Text, nullable=False)
    venue = relationship('PreviewVenue', foreign_keys=[venue_ref_id])


class StatsByQuarter(Base):
    __tablename__ = 'stats_by_quarter'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    total = mapped_column('total', Double, nullable=False)
    quarter1 = mapped_column('quarter1', Double, nullable=True)
    quarter2 = mapped_column('quarter2', Double, nullable=True)
    quarter3 = mapped_column('quarter3', Double, nullable=True)
    quarter4 = mapped_column('quarter4', Double, nullable=True)


class Team(Base):
    __tablename__ = 'team'
    __table_args__ = (
        ForeignKeyConstraint(['location_ref_id'], ['cfbd.venue.cfbd_id'], name='fk_team_location_ref_id_venue'),
        Index('ix_team_location_ref_id', 'location_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=False)
    school = mapped_column('school', Text, nullable=False)
    mascot = mapped_column('mascot', Text, nullable=True)
    abbreviation = mapped_column('abbreviation', Text, nullable=True)
    conference = mapped_column('conference', Text, nullable=True)
    division = mapped_column('division', Text, nullable=True)
    classification = mapped_column('classification', Text, nullable=True)
    color = mapped_column('color', Text, nullable=True)
    alternate_color = mapped_column('alternate_color', Text, nullable=True)
    twitter = mapped_column('twitter', Text, nullable=True)
    location_ref_id = mapped_column('location_ref_id', BigInteger, nullable=True)
    location = relationship('Venue', foreign_keys=[location_ref_id])


class TeamAlternateNames(Base):
    __tablename__ = 'team_alternate_names'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_team_alternate_names_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team.cfbd_id'], name='fk_team_alternate_names_parent_row_id_team'),
        Index('ix_team_alternate_names_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Text, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('Team', foreign_keys=[parent_row_id])


class TeamAts(Base):
    __tablename__ = 'team_ats'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    games = mapped_column('games', Integer, nullable=False)
    ats_wins = mapped_column('ats_wins', Integer, nullable=False)
    ats_losses = mapped_column('ats_losses', Integer, nullable=False)
    ats_pushes = mapped_column('ats_pushes', Integer, nullable=False)
    avg_cover_margin = mapped_column('avg_cover_margin', Double, nullable=True)


class TeamConferenceAffiliation(Base):
    __tablename__ = 'team_conference_affiliation'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_team_conference_affiliation_classification_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference_id = mapped_column('conference_id', Integer, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    conference_abbreviation = mapped_column('conference_abbreviation', Text, nullable=True)
    classification = mapped_column('classification', Text, nullable=True)
    conference_division = mapped_column('conference_division', Text, nullable=True)
    start_year = mapped_column('start_year', Integer, nullable=False)
    end_year = mapped_column('end_year', Integer, nullable=True)


class TeamConferenceChange(Base):
    __tablename__ = 'team_conference_change'
    __table_args__ = (
        CheckConstraint('"from_classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_team_conference_change_from_classification_enum'),
        CheckConstraint('"to_classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_team_conference_change_to_classification_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    from_conference_id = mapped_column('from_conference_id', Integer, nullable=False)
    from_conference = mapped_column('from_conference', Text, nullable=False)
    from_conference_abbreviation = mapped_column('from_conference_abbreviation', Text, nullable=True)
    from_classification = mapped_column('from_classification', Text, nullable=True)
    to_conference_id = mapped_column('to_conference_id', Integer, nullable=False)
    to_conference = mapped_column('to_conference', Text, nullable=False)
    to_conference_abbreviation = mapped_column('to_conference_abbreviation', Text, nullable=True)
    to_classification = mapped_column('to_classification', Text, nullable=True)
    effective_year = mapped_column('effective_year', Integer, nullable=False)


class TeamCoreRating(Base):
    __tablename__ = 'team_core_rating'
    __table_args__ = (
        CheckConstraint('"through_season_type" IN (\'regular\', \'postseason\')', name='ck_team_core_rating_through_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    through_season_type = mapped_column('through_season_type', Text, nullable=False)
    through_week = mapped_column('through_week', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    overall = mapped_column('overall', Double, nullable=False)
    offense = mapped_column('offense', Double, nullable=False)
    defense = mapped_column('defense', Double, nullable=False)
    offense_plays = mapped_column('offense_plays', Integer, nullable=False)
    defense_plays = mapped_column('defense_plays', Integer, nullable=False)
    model_version = mapped_column('model_version', Text, nullable=False)


class TeamElo(Base):
    __tablename__ = 'team_elo'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    elo = mapped_column('elo', Integer, nullable=True)


class TeamExplosiveness(Base):
    __tablename__ = 'team_explosiveness'
    __table_args__ = (
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.stats_by_quarter.cfbd_id'], name='fk_team_explosiveness_overall_ref_id_stats_by_quarter'),
        Index('ix_team_explosiveness_overall_ref_id', 'overall_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    overall = relationship('StatsByQuarter', foreign_keys=[overall_ref_id])


class TeamFieldPosition(Base):
    __tablename__ = 'team_field_position'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    average_start = mapped_column('average_start', Double, nullable=False)
    average_starting_predicted_points = mapped_column('average_starting_predicted_points', Double, nullable=False)


class TeamFpi(Base):
    __tablename__ = 'team_fpi'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    fpi = mapped_column('fpi', Double, nullable=True)


class TeamFpiEfficiencies(Base):
    __tablename__ = 'team_fpi_efficiencies'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_fpi.cfbd_id'], name='fk_team_fpi_efficiencies_parent_row_id_team_fpi'),
        Index('ix_team_fpi_efficiencies_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    special_teams = mapped_column('special_teams', Double, nullable=True)
    defense = mapped_column('defense', Double, nullable=True)
    offense = mapped_column('offense', Double, nullable=True)
    overall = mapped_column('overall', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamFpi', foreign_keys=[parent_row_id])


class TeamFpiResumeRanks(Base):
    __tablename__ = 'team_fpi_resume_ranks'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_fpi.cfbd_id'], name='fk_team_fpi_resume_ranks_parent_row_id_team_fpi'),
        Index('ix_team_fpi_resume_ranks_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_control = mapped_column('game_control', Integer, nullable=True)
    remaining_strength_of_schedule = mapped_column('remaining_strength_of_schedule', Integer, nullable=True)
    strength_of_schedule = mapped_column('strength_of_schedule', Integer, nullable=True)
    average_win_probability = mapped_column('average_win_probability', Integer, nullable=True)
    fpi = mapped_column('fpi', Integer, nullable=True)
    strength_of_record = mapped_column('strength_of_record', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamFpi', foreign_keys=[parent_row_id])


class TeamGamePredictedPointsAdded(Base):
    __tablename__ = 'team_game_predicted_points_added'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_team_game_predicted_points_added_season_type_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    opponent = mapped_column('opponent', Text, nullable=False)


class TeamGamePredictedPointsAddedDefense(Base):
    __tablename__ = 'team_game_predicted_points_added_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_game_predicted_points_added.cfbd_id'], name='fk_team_game_predicted_points_added_defense_parent_row_57fb2cca'),
        Index('ix_team_game_predicted_points_added_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=False)
    second_down = mapped_column('second_down', Double, nullable=False)
    first_down = mapped_column('first_down', Double, nullable=False)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    overall = mapped_column('overall', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamGamePredictedPointsAdded', foreign_keys=[parent_row_id])


class TeamGamePredictedPointsAddedOffense(Base):
    __tablename__ = 'team_game_predicted_points_added_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_game_predicted_points_added.cfbd_id'], name='fk_team_game_predicted_points_added_offense_parent_row_892af2dd'),
        Index('ix_team_game_predicted_points_added_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=False)
    second_down = mapped_column('second_down', Double, nullable=False)
    first_down = mapped_column('first_down', Double, nullable=False)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    overall = mapped_column('overall', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamGamePredictedPointsAdded', foreign_keys=[parent_row_id])


class TeamHavoc(Base):
    __tablename__ = 'team_havoc'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    total = mapped_column('total', Double, nullable=False)
    front_seven = mapped_column('front_seven', Double, nullable=False)
    db = mapped_column('db', Double, nullable=False)


class TeamLogos(Base):
    __tablename__ = 'team_logos'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_team_logos_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team.cfbd_id'], name='fk_team_logos_parent_row_id_team'),
        Index('ix_team_logos_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Text, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('Team', foreign_keys=[parent_row_id])


class TeamPassingGame(Base):
    __tablename__ = 'team_passing_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_team_passing_game_season_type_enum'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.passing_production.cfbd_id'], name='fk_team_passing_game_offense_ref_id_passing_production'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.passing_production.cfbd_id'], name='fk_team_passing_game_defense_ref_id_passing_production'),
        Index('ix_team_passing_game_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_passing_game_defense_ref_id', 'defense_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    opponent = mapped_column('opponent', Text, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense = relationship('PassingProduction', foreign_keys=[offense_ref_id])
    defense = relationship('PassingProduction', foreign_keys=[defense_ref_id])


class TeamPassingSeason(Base):
    __tablename__ = 'team_passing_season'
    __table_args__ = (
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.passing_production.cfbd_id'], name='fk_team_passing_season_offense_ref_id_passing_production'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.passing_production.cfbd_id'], name='fk_team_passing_season_defense_ref_id_passing_production'),
        Index('ix_team_passing_season_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_passing_season_defense_ref_id', 'defense_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense = relationship('PassingProduction', foreign_keys=[offense_ref_id])
    defense = relationship('PassingProduction', foreign_keys=[defense_ref_id])


class TeamPpa(Base):
    __tablename__ = 'team_ppa'
    __table_args__ = (
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.stats_by_quarter.cfbd_id'], name='fk_team_ppa_overall_ref_id_stats_by_quarter'),
        ForeignKeyConstraint(['passing_ref_id'], ['cfbd.stats_by_quarter.cfbd_id'], name='fk_team_ppa_passing_ref_id_stats_by_quarter'),
        ForeignKeyConstraint(['rushing_ref_id'], ['cfbd.stats_by_quarter.cfbd_id'], name='fk_team_ppa_rushing_ref_id_stats_by_quarter'),
        Index('ix_team_ppa_overall_ref_id', 'overall_ref_id'),
        Index('ix_team_ppa_passing_ref_id', 'passing_ref_id'),
        Index('ix_team_ppa_rushing_ref_id', 'rushing_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    passing_ref_id = mapped_column('passing_ref_id', BigInteger, nullable=False)
    rushing_ref_id = mapped_column('rushing_ref_id', BigInteger, nullable=False)
    overall = relationship('StatsByQuarter', foreign_keys=[overall_ref_id])
    passing = relationship('StatsByQuarter', foreign_keys=[passing_ref_id])
    rushing = relationship('StatsByQuarter', foreign_keys=[rushing_ref_id])


class TeamPuntingGame(Base):
    __tablename__ = 'team_punting_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_team_punting_game_season_type_enum'),
        ForeignKeyConstraint(['punting_ref_id'], ['cfbd.team_punting_production.cfbd_id'], name='fk_team_punting_game_punting_ref_id_team_punting_production'),
        ForeignKeyConstraint(['returning_ref_id'], ['cfbd.team_punting_production.cfbd_id'], name='fk_team_punting_game_returning_ref_id_team_punting_production'),
        Index('ix_team_punting_game_punting_ref_id', 'punting_ref_id'),
        Index('ix_team_punting_game_returning_ref_id', 'returning_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    opponent = mapped_column('opponent', Text, nullable=False)
    punting_ref_id = mapped_column('punting_ref_id', BigInteger, nullable=False)
    returning_ref_id = mapped_column('returning_ref_id', BigInteger, nullable=False)
    punting = relationship('TeamPuntingProduction', foreign_keys=[punting_ref_id])
    returning = relationship('TeamPuntingProduction', foreign_keys=[returning_ref_id])


class TeamPuntingProduction(Base):
    __tablename__ = 'team_punting_production'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    punts = mapped_column('punts', Integer, nullable=False)
    punt_yards_available = mapped_column('punt_yards_available', Integer, nullable=False)
    punt_yards = mapped_column('punt_yards', Integer, nullable=True)
    yards_per_punt = mapped_column('yards_per_punt', Double, nullable=True)
    longest_punt = mapped_column('longest_punt', Integer, nullable=True)
    punts50_plus = mapped_column('punts50_plus', Integer, nullable=False)
    net_punt_yards_available = mapped_column('net_punt_yards_available', Integer, nullable=False)
    net_punt_yards = mapped_column('net_punt_yards', Integer, nullable=True)
    net_yards_per_punt = mapped_column('net_yards_per_punt', Double, nullable=True)
    touchbacks = mapped_column('touchbacks', Integer, nullable=False)
    fair_catches = mapped_column('fair_catches', Integer, nullable=False)
    out_of_bounds = mapped_column('out_of_bounds', Integer, nullable=False)
    downed = mapped_column('downed', Integer, nullable=False)
    inside20 = mapped_column('inside20', Integer, nullable=False)
    blocked = mapped_column('blocked', Integer, nullable=False)
    returns = mapped_column('returns', Integer, nullable=False)
    return_yards_available = mapped_column('return_yards_available', Integer, nullable=False)
    return_yards = mapped_column('return_yards', Integer, nullable=True)
    yards_per_return = mapped_column('yards_per_return', Double, nullable=True)
    longest_return = mapped_column('longest_return', Integer, nullable=True)
    returns20_plus = mapped_column('returns20_plus', Integer, nullable=False)
    return_touchdowns = mapped_column('return_touchdowns', Integer, nullable=False)
    muffs = mapped_column('muffs', Integer, nullable=False)
    receiving_team_turnovers = mapped_column('receiving_team_turnovers', Integer, nullable=False)


class TeamPuntingSeason(Base):
    __tablename__ = 'team_punting_season'
    __table_args__ = (
        ForeignKeyConstraint(['punting_ref_id'], ['cfbd.team_punting_production.cfbd_id'], name='fk_team_punting_season_punting_ref_id_team_punting_production'),
        ForeignKeyConstraint(['returning_ref_id'], ['cfbd.team_punting_production.cfbd_id'], name='fk_team_punting_season_returning_ref_id_team_punting_production'),
        Index('ix_team_punting_season_punting_ref_id', 'punting_ref_id'),
        Index('ix_team_punting_season_returning_ref_id', 'returning_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    punting_ref_id = mapped_column('punting_ref_id', BigInteger, nullable=False)
    returning_ref_id = mapped_column('returning_ref_id', BigInteger, nullable=False)
    punting = relationship('TeamPuntingProduction', foreign_keys=[punting_ref_id])
    returning = relationship('TeamPuntingProduction', foreign_keys=[returning_ref_id])


class TeamRecord(Base):
    __tablename__ = 'team_record'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    games = mapped_column('games', Integer, nullable=False)
    wins = mapped_column('wins', Integer, nullable=False)
    losses = mapped_column('losses', Integer, nullable=False)
    ties = mapped_column('ties', Integer, nullable=False)


class TeamRecords(Base):
    __tablename__ = 'team_records'
    __table_args__ = (
        CheckConstraint('"classification" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_team_records_classification_enum'),
        ForeignKeyConstraint(['total_ref_id'], ['cfbd.team_record.cfbd_id'], name='fk_team_records_total_ref_id_team_record'),
        ForeignKeyConstraint(['conference_games_ref_id'], ['cfbd.team_record.cfbd_id'], name='fk_team_records_conference_games_ref_id_team_record'),
        ForeignKeyConstraint(['home_games_ref_id'], ['cfbd.team_record.cfbd_id'], name='fk_team_records_home_games_ref_id_team_record'),
        ForeignKeyConstraint(['away_games_ref_id'], ['cfbd.team_record.cfbd_id'], name='fk_team_records_away_games_ref_id_team_record'),
        ForeignKeyConstraint(['neutral_site_games_ref_id'], ['cfbd.team_record.cfbd_id'], name='fk_team_records_neutral_site_games_ref_id_team_record'),
        ForeignKeyConstraint(['regular_season_ref_id'], ['cfbd.team_record.cfbd_id'], name='fk_team_records_regular_season_ref_id_team_record'),
        ForeignKeyConstraint(['postseason_ref_id'], ['cfbd.team_record.cfbd_id'], name='fk_team_records_postseason_ref_id_team_record'),
        Index('ix_team_records_total_ref_id', 'total_ref_id'),
        Index('ix_team_records_conference_games_ref_id', 'conference_games_ref_id'),
        Index('ix_team_records_home_games_ref_id', 'home_games_ref_id'),
        Index('ix_team_records_away_games_ref_id', 'away_games_ref_id'),
        Index('ix_team_records_neutral_site_games_ref_id', 'neutral_site_games_ref_id'),
        Index('ix_team_records_regular_season_ref_id', 'regular_season_ref_id'),
        Index('ix_team_records_postseason_ref_id', 'postseason_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    classification = mapped_column('classification', Text, nullable=True)
    conference = mapped_column('conference', Text, nullable=False)
    division = mapped_column('division', Text, nullable=False)
    expected_wins = mapped_column('expected_wins', Double, nullable=True)
    total_ref_id = mapped_column('total_ref_id', BigInteger, nullable=False)
    conference_games_ref_id = mapped_column('conference_games_ref_id', BigInteger, nullable=False)
    home_games_ref_id = mapped_column('home_games_ref_id', BigInteger, nullable=False)
    away_games_ref_id = mapped_column('away_games_ref_id', BigInteger, nullable=False)
    neutral_site_games_ref_id = mapped_column('neutral_site_games_ref_id', BigInteger, nullable=False)
    regular_season_ref_id = mapped_column('regular_season_ref_id', BigInteger, nullable=False)
    postseason_ref_id = mapped_column('postseason_ref_id', BigInteger, nullable=False)
    total = relationship('TeamRecord', foreign_keys=[total_ref_id])
    conference_games = relationship('TeamRecord', foreign_keys=[conference_games_ref_id])
    home_games = relationship('TeamRecord', foreign_keys=[home_games_ref_id])
    away_games = relationship('TeamRecord', foreign_keys=[away_games_ref_id])
    neutral_site_games = relationship('TeamRecord', foreign_keys=[neutral_site_games_ref_id])
    regular_season = relationship('TeamRecord', foreign_keys=[regular_season_ref_id])
    postseason = relationship('TeamRecord', foreign_keys=[postseason_ref_id])


class TeamRecruitingRanking(Base):
    __tablename__ = 'team_recruiting_ranking'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    rank = mapped_column('rank', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    points = mapped_column('points', Double, nullable=False)


class TeamRushingGame(Base):
    __tablename__ = 'team_rushing_game'
    __table_args__ = (
        CheckConstraint('"season_type" IN (\'regular\', \'postseason\', \'both\', \'allstar\', \'spring_regular\', \'spring_postseason\')', name='ck_team_rushing_game_season_type_enum'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_rushing_production.cfbd_id'], name='fk_team_rushing_game_offense_ref_id_team_rushing_production'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_rushing_production.cfbd_id'], name='fk_team_rushing_game_defense_ref_id_team_rushing_production'),
        Index('ix_team_rushing_game_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_rushing_game_defense_ref_id', 'defense_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    game_id = mapped_column('game_id', Integer, nullable=False)
    season = mapped_column('season', Integer, nullable=False)
    week = mapped_column('week', Integer, nullable=False)
    season_type = mapped_column('season_type', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    opponent = mapped_column('opponent', Text, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense = relationship('TeamRushingProduction', foreign_keys=[offense_ref_id])
    defense = relationship('TeamRushingProduction', foreign_keys=[defense_ref_id])


class TeamRushingProduction(Base):
    __tablename__ = 'team_rushing_production'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    attempts = mapped_column('attempts', Integer, nullable=False)
    rushing_yards_available = mapped_column('rushing_yards_available', Integer, nullable=False)
    total_rushing_yards = mapped_column('total_rushing_yards', Integer, nullable=True)
    yards_per_carry = mapped_column('yards_per_carry', Double, nullable=True)
    individual_attempts = mapped_column('individual_attempts', Integer, nullable=False)
    unattributed_attempts = mapped_column('unattributed_attempts', Integer, nullable=False)
    sacks = mapped_column('sacks', Integer, nullable=False)
    kneels = mapped_column('kneels', Integer, nullable=False)
    team_rushes = mapped_column('team_rushes', Integer, nullable=False)
    multi_carrier_attempts = mapped_column('multi_carrier_attempts', Integer, nullable=False)
    direction_eligible_attempts = mapped_column('direction_eligible_attempts', Integer, nullable=False)
    direction_available_attempts = mapped_column('direction_available_attempts', Integer, nullable=False)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=False)
    explosiveness = mapped_column('explosiveness', Double, nullable=False)
    touchdown_status_available = mapped_column('touchdown_status_available', Integer, nullable=False)
    rushing_touchdowns = mapped_column('rushing_touchdowns', Integer, nullable=False)


class TeamRushingProductionDirections(Base):
    __tablename__ = 'team_rushing_production_directions'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_rushing_production.cfbd_id'], name='fk_team_rushing_production_directions_parent_row_id_te_10baed55'),
        ForeignKeyConstraint(['unknown_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_team_rushing_production_directions_unknown_ref_id_r_215f49bb'),
        ForeignKeyConstraint(['right_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_team_rushing_production_directions_right_ref_id_rus_8133a9c8'),
        ForeignKeyConstraint(['middle_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_team_rushing_production_directions_middle_ref_id_ru_075a8dfe'),
        ForeignKeyConstraint(['left_ref_id'], ['cfbd.rushing_direction_production.cfbd_id'], name='fk_team_rushing_production_directions_left_ref_id_rush_943b5dbb'),
        Index('ix_team_rushing_production_directions_parent_row_id', 'parent_row_id'),
        Index('ix_team_rushing_production_directions_unknown_ref_id', 'unknown_ref_id'),
        Index('ix_team_rushing_production_directions_right_ref_id', 'right_ref_id'),
        Index('ix_team_rushing_production_directions_middle_ref_id', 'middle_ref_id'),
        Index('ix_team_rushing_production_directions_left_ref_id', 'left_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    unknown_ref_id = mapped_column('unknown_ref_id', BigInteger, nullable=False)
    right_ref_id = mapped_column('right_ref_id', BigInteger, nullable=False)
    middle_ref_id = mapped_column('middle_ref_id', BigInteger, nullable=False)
    left_ref_id = mapped_column('left_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamRushingProduction', foreign_keys=[parent_row_id])
    unknown = relationship('RushingDirectionProduction', foreign_keys=[unknown_ref_id])
    right = relationship('RushingDirectionProduction', foreign_keys=[right_ref_id])
    middle = relationship('RushingDirectionProduction', foreign_keys=[middle_ref_id])
    left = relationship('RushingDirectionProduction', foreign_keys=[left_ref_id])


class TeamRushingSeason(Base):
    __tablename__ = 'team_rushing_season'
    __table_args__ = (
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_rushing_production.cfbd_id'], name='fk_team_rushing_season_offense_ref_id_team_rushing_production'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_rushing_production.cfbd_id'], name='fk_team_rushing_season_defense_ref_id_team_rushing_production'),
        Index('ix_team_rushing_season_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_rushing_season_defense_ref_id', 'defense_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense = relationship('TeamRushingProduction', foreign_keys=[offense_ref_id])
    defense = relationship('TeamRushingProduction', foreign_keys=[defense_ref_id])


class TeamRushingStats(Base):
    __tablename__ = 'team_rushing_stats'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    line_yards_average = mapped_column('line_yards_average', Double, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    second_level_yards_average = mapped_column('second_level_yards_average', Double, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    open_field_yards_average = mapped_column('open_field_yards_average', Double, nullable=False)


class TeamScoringOpportunities(Base):
    __tablename__ = 'team_scoring_opportunities'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    opportunities = mapped_column('opportunities', Integer, nullable=False)
    points = mapped_column('points', Integer, nullable=False)
    points_per_opportunity = mapped_column('points_per_opportunity', Double, nullable=False)


class TeamSeasonAdvancedStats(Base):
    __tablename__ = 'team_season_advanced_stats'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)


class TeamSeasonAdvancedStatsDefense(Base):
    __tablename__ = 'team_season_advanced_stats_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats.cfbd_id'], name='fk_team_season_advanced_stats_defense_parent_row_id_te_b7a2e942'),
        Index('ix_team_season_advanced_stats_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    points_per_opportunity = mapped_column('points_per_opportunity', Double, nullable=False)
    total_opportunies = mapped_column('total_opportunies', Integer, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Integer, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Integer, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Integer, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=True)
    power_rush_attempts = mapped_column('power_rush_attempts', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    drives = mapped_column('drives', Integer, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStats', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsDefenseFieldPosition(Base):
    __tablename__ = 'team_season_advanced_stats_defense_field_position'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_defense.cfbd_id'], name='fk_team_season_advanced_stats_defense_field_position_p_9b943a9b'),
        Index('ix_team_season_advanced_stats_defense_field_position_p_ac85ed80', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    average_predicted_points = mapped_column('average_predicted_points', Double, nullable=True)
    average_start = mapped_column('average_start', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsDefense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsDefenseHavoc(Base):
    __tablename__ = 'team_season_advanced_stats_defense_havoc'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_defense.cfbd_id'], name='fk_team_season_advanced_stats_defense_havoc_parent_row_48a149bb'),
        Index('ix_team_season_advanced_stats_defense_havoc_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db = mapped_column('db', Double, nullable=True)
    front_seven = mapped_column('front_seven', Double, nullable=True)
    total = mapped_column('total', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsDefense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsDefensePassingDowns(Base):
    __tablename__ = 'team_season_advanced_stats_defense_passing_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_defense.cfbd_id'], name='fk_team_season_advanced_stats_defense_passing_downs_pa_cd005e33'),
        Index('ix_team_season_advanced_stats_defense_passing_downs_pa_7804c572', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsDefense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsDefensePassingPlays(Base):
    __tablename__ = 'team_season_advanced_stats_defense_passing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_defense.cfbd_id'], name='fk_team_season_advanced_stats_defense_passing_plays_pa_02a5e3ab'),
        Index('ix_team_season_advanced_stats_defense_passing_plays_pa_d4b712f9', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsDefense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsDefenseRushingPlays(Base):
    __tablename__ = 'team_season_advanced_stats_defense_rushing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_defense.cfbd_id'], name='fk_team_season_advanced_stats_defense_rushing_plays_pa_df6ec7d3'),
        Index('ix_team_season_advanced_stats_defense_rushing_plays_pa_f4d5fe8a', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsDefense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsDefenseStandardDowns(Base):
    __tablename__ = 'team_season_advanced_stats_defense_standard_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_defense.cfbd_id'], name='fk_team_season_advanced_stats_defense_standard_downs_p_a00c5c78'),
        Index('ix_team_season_advanced_stats_defense_standard_downs_p_1c46f70e', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsDefense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsOffense(Base):
    __tablename__ = 'team_season_advanced_stats_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats.cfbd_id'], name='fk_team_season_advanced_stats_offense_parent_row_id_te_550d544d'),
        Index('ix_team_season_advanced_stats_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    points_per_opportunity = mapped_column('points_per_opportunity', Double, nullable=False)
    total_opportunies = mapped_column('total_opportunies', Integer, nullable=False)
    open_field_yards_total = mapped_column('open_field_yards_total', Integer, nullable=False)
    open_field_yards = mapped_column('open_field_yards', Double, nullable=False)
    second_level_yards_total = mapped_column('second_level_yards_total', Integer, nullable=False)
    second_level_yards = mapped_column('second_level_yards', Double, nullable=False)
    line_yards_total = mapped_column('line_yards_total', Integer, nullable=False)
    line_yards = mapped_column('line_yards', Double, nullable=False)
    stuff_rate = mapped_column('stuff_rate', Double, nullable=False)
    power_success = mapped_column('power_success', Double, nullable=True)
    power_rush_attempts = mapped_column('power_rush_attempts', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    drives = mapped_column('drives', Integer, nullable=False)
    plays = mapped_column('plays', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStats', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsOffenseFieldPosition(Base):
    __tablename__ = 'team_season_advanced_stats_offense_field_position'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_offense.cfbd_id'], name='fk_team_season_advanced_stats_offense_field_position_p_944af9d2'),
        Index('ix_team_season_advanced_stats_offense_field_position_p_f1ca6e2a', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    average_predicted_points = mapped_column('average_predicted_points', Double, nullable=True)
    average_start = mapped_column('average_start', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsOffense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsOffenseHavoc(Base):
    __tablename__ = 'team_season_advanced_stats_offense_havoc'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_offense.cfbd_id'], name='fk_team_season_advanced_stats_offense_havoc_parent_row_f22dab29'),
        Index('ix_team_season_advanced_stats_offense_havoc_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db = mapped_column('db', Double, nullable=True)
    front_seven = mapped_column('front_seven', Double, nullable=True)
    total = mapped_column('total', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsOffense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsOffensePassingDowns(Base):
    __tablename__ = 'team_season_advanced_stats_offense_passing_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_offense.cfbd_id'], name='fk_team_season_advanced_stats_offense_passing_downs_pa_761a3058'),
        Index('ix_team_season_advanced_stats_offense_passing_downs_pa_5c9f77af', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsOffense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsOffensePassingPlays(Base):
    __tablename__ = 'team_season_advanced_stats_offense_passing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_offense.cfbd_id'], name='fk_team_season_advanced_stats_offense_passing_plays_pa_2407c023'),
        Index('ix_team_season_advanced_stats_offense_passing_plays_pa_1b7625be', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsOffense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsOffenseRushingPlays(Base):
    __tablename__ = 'team_season_advanced_stats_offense_rushing_plays'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_offense.cfbd_id'], name='fk_team_season_advanced_stats_offense_rushing_plays_pa_69309bdd'),
        Index('ix_team_season_advanced_stats_offense_rushing_plays_pa_94a1d259', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    total_ppa = mapped_column('total_ppa', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsOffense', foreign_keys=[parent_row_id])


class TeamSeasonAdvancedStatsOffenseStandardDowns(Base):
    __tablename__ = 'team_season_advanced_stats_offense_standard_downs'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_advanced_stats_offense.cfbd_id'], name='fk_team_season_advanced_stats_offense_standard_downs_p_7797707b'),
        Index('ix_team_season_advanced_stats_offense_standard_downs_p_b183ed61', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success_rate = mapped_column('success_rate', Double, nullable=False)
    ppa = mapped_column('ppa', Double, nullable=False)
    rate = mapped_column('rate', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonAdvancedStatsOffense', foreign_keys=[parent_row_id])


class TeamSeasonOverview(Base):
    __tablename__ = 'team_season_overview'
    __table_args__ = (
        ForeignKeyConstraint(['advanced_ref_id'], ['cfbd.team_season_advanced_stats.cfbd_id'], name='fk_team_season_overview_advanced_ref_id_team_season_ad_3c0b3694'),
        ForeignKeyConstraint(['passing_ref_id'], ['cfbd.team_passing_season.cfbd_id'], name='fk_team_season_overview_passing_ref_id_team_passing_season'),
        ForeignKeyConstraint(['rushing_ref_id'], ['cfbd.team_rushing_season.cfbd_id'], name='fk_team_season_overview_rushing_ref_id_team_rushing_season'),
        ForeignKeyConstraint(['stat_rankings_ref_id'], ['cfbd.team_season_stat_rankings.cfbd_id'], name='fk_team_season_overview_stat_rankings_ref_id_team_seas_ec0308ec'),
        Index('ix_team_season_overview_advanced_ref_id', 'advanced_ref_id'),
        Index('ix_team_season_overview_passing_ref_id', 'passing_ref_id'),
        Index('ix_team_season_overview_rushing_ref_id', 'rushing_ref_id'),
        Index('ix_team_season_overview_stat_rankings_ref_id', 'stat_rankings_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    advanced_ref_id = mapped_column('advanced_ref_id', BigInteger, nullable=False)
    passing_ref_id = mapped_column('passing_ref_id', BigInteger, nullable=True)
    rushing_ref_id = mapped_column('rushing_ref_id', BigInteger, nullable=True)
    stat_rankings_ref_id = mapped_column('stat_rankings_ref_id', BigInteger, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team_id = mapped_column('team_id', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    advanced = relationship('TeamSeasonAdvancedStats', foreign_keys=[advanced_ref_id])
    passing = relationship('TeamPassingSeason', foreign_keys=[passing_ref_id])
    rushing = relationship('TeamRushingSeason', foreign_keys=[rushing_ref_id])
    stat_rankings = relationship('TeamSeasonStatRankings', foreign_keys=[stat_rankings_ref_id])


class TeamSeasonOverviewError(Base):
    __tablename__ = 'team_season_overview_error'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    message = mapped_column('message', Text, nullable=False)


class TeamSeasonOverviewPlayers(Base):
    __tablename__ = 'team_season_overview_players'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview.cfbd_id'], name='fk_team_season_overview_players_parent_row_id_team_sea_48e94ab8'),
        Index('ix_team_season_overview_players_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverview', foreign_keys=[parent_row_id])


class TeamSeasonOverviewRatings(Base):
    __tablename__ = 'team_season_overview_ratings'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview.cfbd_id'], name='fk_team_season_overview_ratings_parent_row_id_team_sea_a5fc878b'),
        ForeignKeyConstraint(['srs_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_srs_ref_id_team_season_0b28e246'),
        Index('ix_team_season_overview_ratings_parent_row_id', 'parent_row_id'),
        Index('ix_team_season_overview_ratings_srs_ref_id', 'srs_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    srs_ref_id = mapped_column('srs_ref_id', BigInteger, nullable=True)
    elo = mapped_column('elo', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverview', foreign_keys=[parent_row_id])
    srs = relationship('TeamSeasonRankedRating', foreign_keys=[srs_ref_id])


class TeamSeasonOverviewRatingsCore(Base):
    __tablename__ = 'team_season_overview_ratings_core'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview_ratings.cfbd_id'], name='fk_team_season_overview_ratings_core_parent_row_id_tea_6feb5546'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_core_defense_ref_id_te_0ce3234f'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_core_offense_ref_id_te_e393848c'),
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_core_overall_ref_id_te_04670f33'),
        Index('ix_team_season_overview_ratings_core_parent_row_id', 'parent_row_id'),
        Index('ix_team_season_overview_ratings_core_defense_ref_id', 'defense_ref_id'),
        Index('ix_team_season_overview_ratings_core_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_season_overview_ratings_core_overall_ref_id', 'overall_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverviewRatings', foreign_keys=[parent_row_id])
    defense = relationship('TeamSeasonRankedRating', foreign_keys=[defense_ref_id])
    offense = relationship('TeamSeasonRankedRating', foreign_keys=[offense_ref_id])
    overall = relationship('TeamSeasonRankedRating', foreign_keys=[overall_ref_id])


class TeamSeasonOverviewRatingsFpi(Base):
    __tablename__ = 'team_season_overview_ratings_fpi'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview_ratings.cfbd_id'], name='fk_team_season_overview_ratings_fpi_parent_row_id_team_ba02b53d'),
        ForeignKeyConstraint(['special_teams_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_fpi_special_teams_ref__fc2d532d'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_fpi_defense_ref_id_tea_0a936309'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_fpi_offense_ref_id_tea_5db72b39'),
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_fpi_overall_ref_id_tea_93ed44e5'),
        Index('ix_team_season_overview_ratings_fpi_parent_row_id', 'parent_row_id'),
        Index('ix_team_season_overview_ratings_fpi_special_teams_ref_id', 'special_teams_ref_id'),
        Index('ix_team_season_overview_ratings_fpi_defense_ref_id', 'defense_ref_id'),
        Index('ix_team_season_overview_ratings_fpi_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_season_overview_ratings_fpi_overall_ref_id', 'overall_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    special_teams_ref_id = mapped_column('special_teams_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverviewRatings', foreign_keys=[parent_row_id])
    special_teams = relationship('TeamSeasonRankedRating', foreign_keys=[special_teams_ref_id])
    defense = relationship('TeamSeasonRankedRating', foreign_keys=[defense_ref_id])
    offense = relationship('TeamSeasonRankedRating', foreign_keys=[offense_ref_id])
    overall = relationship('TeamSeasonRankedRating', foreign_keys=[overall_ref_id])


class TeamSeasonOverviewRatingsSp(Base):
    __tablename__ = 'team_season_overview_ratings_sp'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview_ratings.cfbd_id'], name='fk_team_season_overview_ratings_sp_parent_row_id_team__10d2c062'),
        ForeignKeyConstraint(['special_teams_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_sp_special_teams_ref_i_6a6c57ef'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_sp_defense_ref_id_team_9849a5b0'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_sp_offense_ref_id_team_fe66d305'),
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.team_season_ranked_rating.cfbd_id'], name='fk_team_season_overview_ratings_sp_overall_ref_id_team_2c97859d'),
        Index('ix_team_season_overview_ratings_sp_parent_row_id', 'parent_row_id'),
        Index('ix_team_season_overview_ratings_sp_special_teams_ref_id', 'special_teams_ref_id'),
        Index('ix_team_season_overview_ratings_sp_defense_ref_id', 'defense_ref_id'),
        Index('ix_team_season_overview_ratings_sp_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_season_overview_ratings_sp_overall_ref_id', 'overall_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    special_teams_ref_id = mapped_column('special_teams_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverviewRatings', foreign_keys=[parent_row_id])
    special_teams = relationship('TeamSeasonRankedRating', foreign_keys=[special_teams_ref_id])
    defense = relationship('TeamSeasonRankedRating', foreign_keys=[defense_ref_id])
    offense = relationship('TeamSeasonRankedRating', foreign_keys=[offense_ref_id])
    overall = relationship('TeamSeasonRankedRating', foreign_keys=[overall_ref_id])


class TeamSeasonOverviewRecord(Base):
    __tablename__ = 'team_season_overview_record'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_overview.cfbd_id'], name='fk_team_season_overview_record_parent_row_id_team_seas_36a825fb'),
        Index('ix_team_season_overview_record_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    ties = mapped_column('ties', Integer, nullable=False)
    losses = mapped_column('losses', Integer, nullable=False)
    wins = mapped_column('wins', Integer, nullable=False)
    games = mapped_column('games', Integer, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonOverview', foreign_keys=[parent_row_id])


class TeamSeasonPlayerPpa(Base):
    __tablename__ = 'team_season_player_ppa'
    __table_args__ = (
        ForeignKeyConstraint(['average_ppa_ref_id'], ['cfbd.team_season_player_ppa_values.cfbd_id'], name='fk_team_season_player_ppa_average_ppa_ref_id_team_seas_d24aaa4b'),
        ForeignKeyConstraint(['total_ppa_ref_id'], ['cfbd.team_season_player_ppa_values.cfbd_id'], name='fk_team_season_player_ppa_total_ppa_ref_id_team_season_f0c523e0'),
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_team_season_player_ppa_id_player'),
        Index('ix_team_season_player_ppa_average_ppa_ref_id', 'average_ppa_ref_id'),
        Index('ix_team_season_player_ppa_total_ppa_ref_id', 'total_ppa_ref_id'),
        Index('ix_team_season_player_ppa_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=True)
    position = mapped_column('position', Text, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    average_ppa_ref_id = mapped_column('average_ppa_ref_id', BigInteger, nullable=False)
    total_ppa_ref_id = mapped_column('total_ppa_ref_id', BigInteger, nullable=False)
    average_ppa = relationship('TeamSeasonPlayerPpaValues', foreign_keys=[average_ppa_ref_id])
    total_ppa = relationship('TeamSeasonPlayerPpaValues', foreign_keys=[total_ppa_ref_id])
    player = relationship('Player', foreign_keys=[id])


class TeamSeasonPlayerPpaValues(Base):
    __tablename__ = 'team_season_player_ppa_values'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    all = mapped_column('all', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)


class TeamSeasonPlayerUsage(Base):
    __tablename__ = 'team_season_player_usage'
    __table_args__ = (
        ForeignKeyConstraint(['id'], ['cfbd.player.id'], name='fk_team_season_player_usage_id_player'),
        Index('ix_team_season_player_usage_id', 'id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    id = mapped_column('id', Text, nullable=False)
    name = mapped_column('name', Text, nullable=True)
    position = mapped_column('position', Text, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    player = relationship('Player', foreign_keys=[id])


class TeamSeasonPlayerUsageUsage(Base):
    __tablename__ = 'team_season_player_usage_usage'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_player_usage.cfbd_id'], name='fk_team_season_player_usage_usage_parent_row_id_team_s_e3f52a8e'),
        Index('ix_team_season_player_usage_usage_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=True)
    second_down = mapped_column('second_down', Double, nullable=True)
    first_down = mapped_column('first_down', Double, nullable=True)
    rush = mapped_column('rush', Double, nullable=True)
    pass_ = mapped_column('pass', Double, nullable=True)
    overall = mapped_column('overall', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonPlayerUsage', foreign_keys=[parent_row_id])


class TeamSeasonPredictedPointsAdded(Base):
    __tablename__ = 'team_season_predicted_points_added'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    team = mapped_column('team', Text, nullable=False)


class TeamSeasonPredictedPointsAddedDefense(Base):
    __tablename__ = 'team_season_predicted_points_added_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_predicted_points_added.cfbd_id'], name='fk_team_season_predicted_points_added_defense_parent_r_360fc03c'),
        Index('ix_team_season_predicted_points_added_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=False)
    second_down = mapped_column('second_down', Double, nullable=False)
    first_down = mapped_column('first_down', Double, nullable=False)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    overall = mapped_column('overall', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonPredictedPointsAdded', foreign_keys=[parent_row_id])


class TeamSeasonPredictedPointsAddedDefenseCumulative(Base):
    __tablename__ = 'team_season_predicted_points_added_defense_cumulative'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_predicted_points_added_defense.cfbd_id'], name='fk_team_season_predicted_points_added_defense_cumulati_4a506968'),
        Index('ix_team_season_predicted_points_added_defense_cumulati_db616d99', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    total = mapped_column('total', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonPredictedPointsAddedDefense', foreign_keys=[parent_row_id])


class TeamSeasonPredictedPointsAddedOffense(Base):
    __tablename__ = 'team_season_predicted_points_added_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_predicted_points_added.cfbd_id'], name='fk_team_season_predicted_points_added_offense_parent_r_5bb95edb'),
        Index('ix_team_season_predicted_points_added_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    third_down = mapped_column('third_down', Double, nullable=False)
    second_down = mapped_column('second_down', Double, nullable=False)
    first_down = mapped_column('first_down', Double, nullable=False)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    overall = mapped_column('overall', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonPredictedPointsAdded', foreign_keys=[parent_row_id])


class TeamSeasonPredictedPointsAddedOffenseCumulative(Base):
    __tablename__ = 'team_season_predicted_points_added_offense_cumulative'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_season_predicted_points_added_offense.cfbd_id'], name='fk_team_season_predicted_points_added_offense_cumulati_728b6479'),
        Index('ix_team_season_predicted_points_added_offense_cumulati_dfc25632', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=False)
    passing = mapped_column('passing', Double, nullable=False)
    total = mapped_column('total', Double, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSeasonPredictedPointsAddedOffense', foreign_keys=[parent_row_id])


class TeamSeasonRankedRating(Base):
    __tablename__ = 'team_season_ranked_rating'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rating = mapped_column('rating', Double, nullable=True)
    rank = mapped_column('rank', Integer, nullable=True)


class TeamSeasonStatRankings(Base):
    __tablename__ = 'team_season_stat_rankings'
    __table_args__ = (
        CheckConstraint('"division" IN (\'fbs\', \'fcs\', \'ii\', \'ii/iii\', \'iii\')', name='ck_team_season_stat_rankings_division_enum'),
        ForeignKeyConstraint(['offense_ref_id'], ['cfbd.record_stat_metric_key_team_stat_rank_or_null.cfbd_id'], name='fk_team_season_stat_rankings_offense_ref_id_record_sta_493b05a8'),
        ForeignKeyConstraint(['defense_ref_id'], ['cfbd.record_stat_metric_key_team_stat_rank_or_null.cfbd_id'], name='fk_team_season_stat_rankings_defense_ref_id_record_sta_2e763ac3'),
        Index('ix_team_season_stat_rankings_offense_ref_id', 'offense_ref_id'),
        Index('ix_team_season_stat_rankings_defense_ref_id', 'defense_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team_id = mapped_column('team_id', Double, nullable=False)
    season = mapped_column('season', Double, nullable=False)
    division = mapped_column('division', Text, nullable=False)
    division_team_count = mapped_column('division_team_count', Double, nullable=False)
    calculated_at = mapped_column('calculated_at', Text, nullable=False)
    expires_at = mapped_column('expires_at', Text, nullable=False)
    source_updated_at = mapped_column('source_updated_at', Text, nullable=False)
    offense_ref_id = mapped_column('offense_ref_id', BigInteger, nullable=False)
    defense_ref_id = mapped_column('defense_ref_id', BigInteger, nullable=False)
    offense = relationship('RecordStatMetricKeyTeamStatRankOrNull', foreign_keys=[offense_ref_id])
    defense = relationship('RecordStatMetricKeyTeamStatRankOrNull', foreign_keys=[defense_ref_id])


class TeamSp(Base):
    __tablename__ = 'team_sp'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    rating = mapped_column('rating', Double, nullable=False)
    ranking = mapped_column('ranking', Integer, nullable=True)
    second_order_wins = mapped_column('second_order_wins', Double, nullable=True)
    sos = mapped_column('sos', Double, nullable=True)


class TeamSpDefense(Base):
    __tablename__ = 'team_sp_defense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_sp.cfbd_id'], name='fk_team_sp_defense_parent_row_id_team_sp'),
        Index('ix_team_sp_defense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    passing = mapped_column('passing', Double, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success = mapped_column('success', Double, nullable=True)
    rating = mapped_column('rating', Double, nullable=False)
    ranking = mapped_column('ranking', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSp', foreign_keys=[parent_row_id])


class TeamSpDefenseHavoc(Base):
    __tablename__ = 'team_sp_defense_havoc'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_sp_defense.cfbd_id'], name='fk_team_sp_defense_havoc_parent_row_id_team_sp_defense'),
        Index('ix_team_sp_defense_havoc_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    db = mapped_column('db', Double, nullable=True)
    front_seven = mapped_column('front_seven', Double, nullable=True)
    total = mapped_column('total', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSpDefense', foreign_keys=[parent_row_id])


class TeamSpOffense(Base):
    __tablename__ = 'team_sp_offense'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_sp.cfbd_id'], name='fk_team_sp_offense_parent_row_id_team_sp'),
        Index('ix_team_sp_offense_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    pace = mapped_column('pace', Double, nullable=True)
    run_rate = mapped_column('run_rate', Double, nullable=True)
    passing_downs = mapped_column('passing_downs', Double, nullable=True)
    standard_downs = mapped_column('standard_downs', Double, nullable=True)
    passing = mapped_column('passing', Double, nullable=True)
    rushing = mapped_column('rushing', Double, nullable=True)
    explosiveness = mapped_column('explosiveness', Double, nullable=True)
    success = mapped_column('success', Double, nullable=True)
    rating = mapped_column('rating', Double, nullable=False)
    ranking = mapped_column('ranking', Integer, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSp', foreign_keys=[parent_row_id])


class TeamSpSpecialTeams(Base):
    __tablename__ = 'team_sp_special_teams'
    __table_args__ = (
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.team_sp.cfbd_id'], name='fk_team_sp_special_teams_parent_row_id_team_sp'),
        Index('ix_team_sp_special_teams_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rating = mapped_column('rating', Double, nullable=True)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    parent = relationship('TeamSp', foreign_keys=[parent_row_id])


class TeamSrs(Base):
    __tablename__ = 'team_srs'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=True)
    division = mapped_column('division', Text, nullable=True)
    rating = mapped_column('rating', Double, nullable=False)
    ranking = mapped_column('ranking', Integer, nullable=True)


class TeamStat(Base):
    __tablename__ = 'team_stat'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    season = mapped_column('season', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    conference = mapped_column('conference', Text, nullable=False)
    stat_name = mapped_column('stat_name', Text, nullable=False)
    stat_value = mapped_column('stat_value', JSONB, nullable=False)


class TeamStatRank(Base):
    __tablename__ = 'team_stat_rank'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    rank = mapped_column('rank', Double, nullable=False)
    population = mapped_column('population', Double, nullable=False)
    tied = mapped_column('tied', Boolean, nullable=False)
    percentile = mapped_column('percentile', Double, nullable=False)


class TeamSuccessRates(Base):
    __tablename__ = 'team_success_rates'
    __table_args__ = (
        ForeignKeyConstraint(['overall_ref_id'], ['cfbd.stats_by_quarter.cfbd_id'], name='fk_team_success_rates_overall_ref_id_stats_by_quarter'),
        ForeignKeyConstraint(['standard_downs_ref_id'], ['cfbd.stats_by_quarter.cfbd_id'], name='fk_team_success_rates_standard_downs_ref_id_stats_by_quarter'),
        ForeignKeyConstraint(['passing_downs_ref_id'], ['cfbd.stats_by_quarter.cfbd_id'], name='fk_team_success_rates_passing_downs_ref_id_stats_by_quarter'),
        Index('ix_team_success_rates_overall_ref_id', 'overall_ref_id'),
        Index('ix_team_success_rates_standard_downs_ref_id', 'standard_downs_ref_id'),
        Index('ix_team_success_rates_passing_downs_ref_id', 'passing_downs_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    team = mapped_column('team', Text, nullable=False)
    overall_ref_id = mapped_column('overall_ref_id', BigInteger, nullable=False)
    standard_downs_ref_id = mapped_column('standard_downs_ref_id', BigInteger, nullable=False)
    passing_downs_ref_id = mapped_column('passing_downs_ref_id', BigInteger, nullable=False)
    overall = relationship('StatsByQuarter', foreign_keys=[overall_ref_id])
    standard_downs = relationship('StatsByQuarter', foreign_keys=[standard_downs_ref_id])
    passing_downs = relationship('StatsByQuarter', foreign_keys=[passing_downs_ref_id])


class TeamTalent(Base):
    __tablename__ = 'team_talent'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    year = mapped_column('year', Integer, nullable=False)
    team = mapped_column('team', Text, nullable=False)
    talent = mapped_column('talent', Double, nullable=False)


class UserFeatureAccess(Base):
    __tablename__ = 'user_feature_access'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    adjusted_metrics = mapped_column('adjusted_metrics', Boolean, nullable=False)
    weather = mapped_column('weather', Boolean, nullable=False)
    scoreboard = mapped_column('scoreboard', Boolean, nullable=False)
    live_play_by_play = mapped_column('live_play_by_play', Boolean, nullable=False)
    graph_ql = mapped_column('graph_ql', Boolean, nullable=False)


class UserInfo(Base):
    __tablename__ = 'user_info'
    __table_args__ = (
        ForeignKeyConstraint(['features_ref_id'], ['cfbd.user_feature_access.cfbd_id'], name='fk_user_info_features_ref_id_user_feature_access'),
        Index('ix_user_info_features_ref_id', 'features_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    patron_level = mapped_column('patron_level', Double, nullable=False)
    tier_name = mapped_column('tier_name', Text, nullable=False)
    monthly_limit = mapped_column('monthly_limit', Double, nullable=True)
    remaining_calls = mapped_column('remaining_calls', Double, nullable=True)
    used_calls = mapped_column('used_calls', Double, nullable=True)
    reset_at = mapped_column('reset_at', Text, nullable=False)
    shared_pool = mapped_column('shared_pool', Boolean, nullable=False)
    features_ref_id = mapped_column('features_ref_id', BigInteger, nullable=False)
    features = relationship('UserFeatureAccess', foreign_keys=[features_ref_id])


class UserInfoProducts(Base):
    __tablename__ = 'user_info_products'
    __table_args__ = (
        UniqueConstraint('parent_row_id', 'collection_position', name='uq_user_info_products_parent_position'),
        ForeignKeyConstraint(['parent_row_id'], ['cfbd.user_info.cfbd_id'], name='fk_user_info_products_parent_row_id_user_info'),
        Index('ix_user_info_products_parent_row_id', 'parent_row_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    position = mapped_column('position', Integer, nullable=False)
    value = mapped_column('value', Text, nullable=False)
    parent_row_id = mapped_column('parent_row_id', BigInteger, nullable=False)
    collection_position = mapped_column('collection_position', Integer, nullable=False)
    parent = relationship('UserInfo', foreign_keys=[parent_row_id])


class UserUsage(Base):
    __tablename__ = 'user_usage'
    __table_args__ = (
        CheckConstraint('"api" IN (\'all\', \'cfb\', \'cbb\')', name='ck_user_usage_api_enum'),
        ForeignKeyConstraint(['window_ref_id'], ['cfbd.user_usage_window.cfbd_id'], name='fk_user_usage_window_ref_id_user_usage_window'),
        ForeignKeyConstraint(['totals_ref_id'], ['cfbd.user_usage_totals.cfbd_id'], name='fk_user_usage_totals_ref_id_user_usage_totals'),
        Index('ix_user_usage_window_ref_id', 'window_ref_id'),
        Index('ix_user_usage_totals_ref_id', 'totals_ref_id'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    window_ref_id = mapped_column('window_ref_id', BigInteger, nullable=False)
    api = mapped_column('api', Text, nullable=False)
    totals_ref_id = mapped_column('totals_ref_id', BigInteger, nullable=False)
    window = relationship('UserUsageWindow', foreign_keys=[window_ref_id])
    totals = relationship('UserUsageTotals', foreign_keys=[totals_ref_id])


class UserUsageEndpoint(Base):
    __tablename__ = 'user_usage_endpoint'
    __table_args__ = (
        CheckConstraint('"api" IN (\'all\', \'cfb\', \'cbb\')', name='ck_user_usage_endpoint_api_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    api = mapped_column('api', Text, nullable=False)
    endpoint = mapped_column('endpoint', Text, nullable=False)
    requests = mapped_column('requests', Double, nullable=False)
    last_used_at = mapped_column('last_used_at', Text, nullable=False)


class UserUsageRecentRequest(Base):
    __tablename__ = 'user_usage_recent_request'
    __table_args__ = (
        CheckConstraint('"api" IN (\'all\', \'cfb\', \'cbb\')', name='ck_user_usage_recent_request_api_enum'),
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    api = mapped_column('api', Text, nullable=False)
    endpoint = mapped_column('endpoint', Text, nullable=False)
    requested_at = mapped_column('requested_at', Text, nullable=False)


class UserUsageTotals(Base):
    __tablename__ = 'user_usage_totals'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    requests = mapped_column('requests', Double, nullable=False)
    cfb_requests = mapped_column('cfb_requests', Double, nullable=False)
    cbb_requests = mapped_column('cbb_requests', Double, nullable=False)
    unique_endpoints = mapped_column('unique_endpoints', Double, nullable=False)


class UserUsageWindow(Base):
    __tablename__ = 'user_usage_window'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    start = mapped_column('start', Text, nullable=False)
    end = mapped_column('end', Text, nullable=False)


class Venue(Base):
    __tablename__ = 'venue'
    __table_args__ = (
        {'schema': 'cfbd'},
    )
    cfbd_id = mapped_column('cfbd_id', BigInteger, Identity(always=True), primary_key=True, nullable=True)
    id = mapped_column('id', Integer, nullable=True)
    name = mapped_column('name', Text, nullable=True)
    city = mapped_column('city', Text, nullable=True)
    state = mapped_column('state', Text, nullable=True)
    zip = mapped_column('zip', Text, nullable=True)
    country_code = mapped_column('country_code', Text, nullable=True)
    timezone = mapped_column('timezone', Text, nullable=True)
    latitude = mapped_column('latitude', Double, nullable=True)
    longitude = mapped_column('longitude', Double, nullable=True)
    elevation = mapped_column('elevation', Text, nullable=True)
    capacity = mapped_column('capacity', Integer, nullable=True)
    construction_year = mapped_column('construction_year', Integer, nullable=True)
    grass = mapped_column('grass', Boolean, nullable=True)
    dome = mapped_column('dome', Boolean, nullable=True)


class WikidataEntity(Base):
    __tablename__ = 'wikidata_entity'
    __table_args__ = (
        PrimaryKeyConstraint('wikidata_id', name='pk_wikidata_entity_wikidata_id'),
        {'schema': 'cfbd'},
    )
    wikidata_id = mapped_column('wikidata_id', Text, nullable=False)


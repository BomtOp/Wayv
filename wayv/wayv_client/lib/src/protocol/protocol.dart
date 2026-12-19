/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:wayv_client/src/protocol/app_notification_record.dart'
    as _is5m46wl;
import 'package:wayv_client/src/protocol/commuter_profile.dart' as _ic84x7nt;
import 'package:wayv_client/src/protocol/driver_offer_record.dart' as _i8nmolq0;
import 'package:wayv_client/src/protocol/dtos/campus_challenge_dto.dart'
    as _idliv6p1;
import 'package:wayv_client/src/protocol/dtos/partner_recommendation_dto.dart'
    as _ih3hei98;
import 'package:wayv_client/src/protocol/reliability_event_record.dart'
    as _isbjl6ps;
import 'package:wayv_client/src/protocol/ride_chat_message.dart' as _i77emgkc;
import 'app_notification_record.dart' as _idh4b464;
import 'community.dart' as _i2q09qvg;
import 'community_announcement.dart' as _ijrkiufj;
import 'commute_preference.dart' as _i7z6mi2x;
import 'commuter_profile.dart' as _ikykwxrn;
import 'driver_offer_record.dart' as _i92vtdze;
import 'dtos/backup_outcome_dto.dart' as _i89vqjwo;
import 'dtos/campus_challenge_dto.dart' as _it2z1ggo;
import 'dtos/community_dashboard_dto.dart' as _iuoq1au7;
import 'dtos/leaderboard_entry_dto.dart' as _ivkp4ucr;
import 'dtos/match_item_dto.dart' as _i3o5k9h1;
import 'dtos/match_search_dto.dart' as _ijq7wkja;
import 'dtos/partner_recommendation_dto.dart' as _ip86cuk3;
import 'dtos/rewards_dto.dart' as _iaunbc73;
import 'dtos/ride_state_dto.dart' as _iacr3rzf;
import 'dtos/voice_command_dto.dart' as _ifo3a6fu;
import 'dtos/wallet_dto.dart' as _it6c7dhx;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'payment_record.dart' as _igs2b102;
import 'referral_record.dart' as _i4max5np;
import 'reliability_event_record.dart' as _iay6m7lf;
import 'reward_redemption_record.dart' as _ildxpe3v;
import 'ride_chat_message.dart' as _iwdn8wnv;
import 'ride_group_record.dart' as _io8m72ij;
import 'ride_member_record.dart' as _idr1w5es;
export 'app_notification_record.dart';
export 'community.dart';
export 'community_announcement.dart';
export 'commute_preference.dart';
export 'commuter_profile.dart';
export 'driver_offer_record.dart';
export 'dtos/backup_outcome_dto.dart';
export 'dtos/campus_challenge_dto.dart';
export 'dtos/community_dashboard_dto.dart';
export 'dtos/leaderboard_entry_dto.dart';
export 'dtos/match_item_dto.dart';
export 'dtos/match_search_dto.dart';
export 'dtos/partner_recommendation_dto.dart';
export 'dtos/rewards_dto.dart';
export 'dtos/ride_state_dto.dart';
export 'dtos/voice_command_dto.dart';
export 'dtos/wallet_dto.dart';
export 'greetings/greeting.dart';
export 'payment_record.dart';
export 'referral_record.dart';
export 'reliability_event_record.dart';
export 'reward_redemption_record.dart';
export 'ride_chat_message.dart';
export 'ride_group_record.dart';
export 'ride_member_record.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_idh4b464.AppNotificationRecord>,
          _isc.getType<_i2q09qvg.Community>,
          _isc.getType<_ijrkiufj.CommunityAnnouncement>,
          _isc.getType<_i7z6mi2x.CommutePreference>,
          _isc.getType<_ikykwxrn.CommuterProfile>,
          _isc.getType<_i92vtdze.DriverOfferRecord>,
          _isc.getType<_i89vqjwo.BackupOutcomeDto>,
          _isc.getType<_it2z1ggo.CampusChallengeDto>,
          _isc.getType<_iuoq1au7.CommunityDashboardDto>,
          _isc.getType<_ivkp4ucr.LeaderboardEntryDto>,
          _isc.getType<_i3o5k9h1.MatchItemDto>,
          _isc.getType<_ijq7wkja.MatchSearchDto>,
          _isc.getType<_ip86cuk3.PartnerRecommendationDto>,
          _isc.getType<_iaunbc73.RewardsDto>,
          _isc.getType<_iacr3rzf.RideStateDto>,
          _isc.getType<_ifo3a6fu.VoiceCommandDto>,
          _isc.getType<_it6c7dhx.WalletDto>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_igs2b102.PaymentRecord>,
          _isc.getType<_i4max5np.ReferralRecord>,
          _isc.getType<_iay6m7lf.ReliabilityEventRecord>,
          _isc.getType<_ildxpe3v.RewardRedemptionRecord>,
          _isc.getType<_iwdn8wnv.RideChatMessage>,
          _isc.getType<_io8m72ij.RideGroupRecord>,
          _isc.getType<_idr1w5es.RideMemberRecord>,
          _isc.getType<_idh4b464.AppNotificationRecord?>,
          _isc.getType<_i2q09qvg.Community?>,
          _isc.getType<_ijrkiufj.CommunityAnnouncement?>,
          _isc.getType<_i7z6mi2x.CommutePreference?>,
          _isc.getType<_ikykwxrn.CommuterProfile?>,
          _isc.getType<_i92vtdze.DriverOfferRecord?>,
          _isc.getType<_i89vqjwo.BackupOutcomeDto?>,
          _isc.getType<_it2z1ggo.CampusChallengeDto?>,
          _isc.getType<_iuoq1au7.CommunityDashboardDto?>,
          _isc.getType<_ivkp4ucr.LeaderboardEntryDto?>,
          _isc.getType<_i3o5k9h1.MatchItemDto?>,
          _isc.getType<_ijq7wkja.MatchSearchDto?>,
          _isc.getType<_ip86cuk3.PartnerRecommendationDto?>,
          _isc.getType<_iaunbc73.RewardsDto?>,
          _isc.getType<_iacr3rzf.RideStateDto?>,
          _isc.getType<_ifo3a6fu.VoiceCommandDto?>,
          _isc.getType<_it6c7dhx.WalletDto?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_igs2b102.PaymentRecord?>,
          _isc.getType<_i4max5np.ReferralRecord?>,
          _isc.getType<_iay6m7lf.ReliabilityEventRecord?>,
          _isc.getType<_ildxpe3v.RewardRedemptionRecord?>,
          _isc.getType<_iwdn8wnv.RideChatMessage?>,
          _isc.getType<_io8m72ij.RideGroupRecord?>,
          _isc.getType<_idr1w5es.RideMemberRecord?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ijrkiufj.CommunityAnnouncement>>,
          _isc.getType<List<_ikykwxrn.CommuterProfile>>,
          _isc.getType<Map<String, double>>,
          _isc.getType<List<_ivkp4ucr.LeaderboardEntryDto>>,
          _isc.getType<List<_i3o5k9h1.MatchItemDto>>,
          _isc.getType<List<_ildxpe3v.RewardRedemptionRecord>>,
          _isc.getType<List<_idr1w5es.RideMemberRecord>>,
          _isc.getType<List<_igs2b102.PaymentRecord>>,
          _isc.getType<List<_ic84x7nt.CommuterProfile>>,
          _isc.getType<List<_is5m46wl.AppNotificationRecord>>,
          _isc.getType<List<_i8nmolq0.DriverOfferRecord>>,
          _isc.getType<List<_ih3hei98.PartnerRecommendationDto>>,
          _isc.getType<List<_isbjl6ps.ReliabilityEventRecord>>,
          _isc.getType<List<_idliv6p1.CampusChallengeDto>>,
          _isc.getType<List<_i77emgkc.RideChatMessage>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AppNotificationRecord',
          'Community',
          'CommunityAnnouncement',
          'CommutePreference',
          'CommuterProfile',
          'DriverOfferRecord',
          'BackupOutcomeDto',
          'CampusChallengeDto',
          'CommunityDashboardDto',
          'LeaderboardEntryDto',
          'MatchItemDto',
          'MatchSearchDto',
          'PartnerRecommendationDto',
          'RewardsDto',
          'RideStateDto',
          'VoiceCommandDto',
          'WalletDto',
          'Greeting',
          'PaymentRecord',
          'ReferralRecord',
          'ReliabilityEventRecord',
          'RewardRedemptionRecord',
          'RideChatMessage',
          'RideGroupRecord',
          'RideMemberRecord',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _idh4b464.AppNotificationRecord) {
      return _idh4b464.AppNotificationRecord.fromJson(data) as T;
    }
    if (t == _i2q09qvg.Community) {
      return _i2q09qvg.Community.fromJson(data) as T;
    }
    if (t == _ijrkiufj.CommunityAnnouncement) {
      return _ijrkiufj.CommunityAnnouncement.fromJson(data) as T;
    }
    if (t == _i7z6mi2x.CommutePreference) {
      return _i7z6mi2x.CommutePreference.fromJson(data) as T;
    }
    if (t == _ikykwxrn.CommuterProfile) {
      return _ikykwxrn.CommuterProfile.fromJson(data) as T;
    }
    if (t == _i92vtdze.DriverOfferRecord) {
      return _i92vtdze.DriverOfferRecord.fromJson(data) as T;
    }
    if (t == _i89vqjwo.BackupOutcomeDto) {
      return _i89vqjwo.BackupOutcomeDto.fromJson(data) as T;
    }
    if (t == _it2z1ggo.CampusChallengeDto) {
      return _it2z1ggo.CampusChallengeDto.fromJson(data) as T;
    }
    if (t == _iuoq1au7.CommunityDashboardDto) {
      return _iuoq1au7.CommunityDashboardDto.fromJson(data) as T;
    }
    if (t == _ivkp4ucr.LeaderboardEntryDto) {
      return _ivkp4ucr.LeaderboardEntryDto.fromJson(data) as T;
    }
    if (t == _i3o5k9h1.MatchItemDto) {
      return _i3o5k9h1.MatchItemDto.fromJson(data) as T;
    }
    if (t == _ijq7wkja.MatchSearchDto) {
      return _ijq7wkja.MatchSearchDto.fromJson(data) as T;
    }
    if (t == _ip86cuk3.PartnerRecommendationDto) {
      return _ip86cuk3.PartnerRecommendationDto.fromJson(data) as T;
    }
    if (t == _iaunbc73.RewardsDto) {
      return _iaunbc73.RewardsDto.fromJson(data) as T;
    }
    if (t == _iacr3rzf.RideStateDto) {
      return _iacr3rzf.RideStateDto.fromJson(data) as T;
    }
    if (t == _ifo3a6fu.VoiceCommandDto) {
      return _ifo3a6fu.VoiceCommandDto.fromJson(data) as T;
    }
    if (t == _it6c7dhx.WalletDto) {
      return _it6c7dhx.WalletDto.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _igs2b102.PaymentRecord) {
      return _igs2b102.PaymentRecord.fromJson(data) as T;
    }
    if (t == _i4max5np.ReferralRecord) {
      return _i4max5np.ReferralRecord.fromJson(data) as T;
    }
    if (t == _iay6m7lf.ReliabilityEventRecord) {
      return _iay6m7lf.ReliabilityEventRecord.fromJson(data) as T;
    }
    if (t == _ildxpe3v.RewardRedemptionRecord) {
      return _ildxpe3v.RewardRedemptionRecord.fromJson(data) as T;
    }
    if (t == _iwdn8wnv.RideChatMessage) {
      return _iwdn8wnv.RideChatMessage.fromJson(data) as T;
    }
    if (t == _io8m72ij.RideGroupRecord) {
      return _io8m72ij.RideGroupRecord.fromJson(data) as T;
    }
    if (t == _idr1w5es.RideMemberRecord) {
      return _idr1w5es.RideMemberRecord.fromJson(data) as T;
    }
    if (t == _isc.getType<_idh4b464.AppNotificationRecord?>()) {
      return (data != null
              ? _idh4b464.AppNotificationRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2q09qvg.Community?>()) {
      return (data != null ? _i2q09qvg.Community.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijrkiufj.CommunityAnnouncement?>()) {
      return (data != null
              ? _ijrkiufj.CommunityAnnouncement.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7z6mi2x.CommutePreference?>()) {
      return (data != null ? _i7z6mi2x.CommutePreference.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikykwxrn.CommuterProfile?>()) {
      return (data != null ? _ikykwxrn.CommuterProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i92vtdze.DriverOfferRecord?>()) {
      return (data != null ? _i92vtdze.DriverOfferRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i89vqjwo.BackupOutcomeDto?>()) {
      return (data != null ? _i89vqjwo.BackupOutcomeDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it2z1ggo.CampusChallengeDto?>()) {
      return (data != null ? _it2z1ggo.CampusChallengeDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iuoq1au7.CommunityDashboardDto?>()) {
      return (data != null
              ? _iuoq1au7.CommunityDashboardDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivkp4ucr.LeaderboardEntryDto?>()) {
      return (data != null
              ? _ivkp4ucr.LeaderboardEntryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3o5k9h1.MatchItemDto?>()) {
      return (data != null ? _i3o5k9h1.MatchItemDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijq7wkja.MatchSearchDto?>()) {
      return (data != null ? _ijq7wkja.MatchSearchDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip86cuk3.PartnerRecommendationDto?>()) {
      return (data != null
              ? _ip86cuk3.PartnerRecommendationDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iaunbc73.RewardsDto?>()) {
      return (data != null ? _iaunbc73.RewardsDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iacr3rzf.RideStateDto?>()) {
      return (data != null ? _iacr3rzf.RideStateDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifo3a6fu.VoiceCommandDto?>()) {
      return (data != null ? _ifo3a6fu.VoiceCommandDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it6c7dhx.WalletDto?>()) {
      return (data != null ? _it6c7dhx.WalletDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igs2b102.PaymentRecord?>()) {
      return (data != null ? _igs2b102.PaymentRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4max5np.ReferralRecord?>()) {
      return (data != null ? _i4max5np.ReferralRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iay6m7lf.ReliabilityEventRecord?>()) {
      return (data != null
              ? _iay6m7lf.ReliabilityEventRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ildxpe3v.RewardRedemptionRecord?>()) {
      return (data != null
              ? _ildxpe3v.RewardRedemptionRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwdn8wnv.RideChatMessage?>()) {
      return (data != null ? _iwdn8wnv.RideChatMessage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io8m72ij.RideGroupRecord?>()) {
      return (data != null ? _io8m72ij.RideGroupRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idr1w5es.RideMemberRecord?>()) {
      return (data != null ? _idr1w5es.RideMemberRecord.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ijrkiufj.CommunityAnnouncement>) {
      return (data as List)
              .map((e) => deserialize<_ijrkiufj.CommunityAnnouncement>(e))
              .toList()
          as T;
    }
    if (t == List<_ikykwxrn.CommuterProfile>) {
      return (data as List)
              .map((e) => deserialize<_ikykwxrn.CommuterProfile>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == List<_ivkp4ucr.LeaderboardEntryDto>) {
      return (data as List)
              .map((e) => deserialize<_ivkp4ucr.LeaderboardEntryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i3o5k9h1.MatchItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i3o5k9h1.MatchItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ildxpe3v.RewardRedemptionRecord>) {
      return (data as List)
              .map((e) => deserialize<_ildxpe3v.RewardRedemptionRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_idr1w5es.RideMemberRecord>) {
      return (data as List)
              .map((e) => deserialize<_idr1w5es.RideMemberRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_igs2b102.PaymentRecord>) {
      return (data as List)
              .map((e) => deserialize<_igs2b102.PaymentRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_ic84x7nt.CommuterProfile>) {
      return (data as List)
              .map((e) => deserialize<_ic84x7nt.CommuterProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_is5m46wl.AppNotificationRecord>) {
      return (data as List)
              .map((e) => deserialize<_is5m46wl.AppNotificationRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i8nmolq0.DriverOfferRecord>) {
      return (data as List)
              .map((e) => deserialize<_i8nmolq0.DriverOfferRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_ih3hei98.PartnerRecommendationDto>) {
      return (data as List)
              .map((e) => deserialize<_ih3hei98.PartnerRecommendationDto>(e))
              .toList()
          as T;
    }
    if (t == List<_isbjl6ps.ReliabilityEventRecord>) {
      return (data as List)
              .map((e) => deserialize<_isbjl6ps.ReliabilityEventRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_idliv6p1.CampusChallengeDto>) {
      return (data as List)
              .map((e) => deserialize<_idliv6p1.CampusChallengeDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i77emgkc.RideChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_i77emgkc.RideChatMessage>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _idh4b464.AppNotificationRecord => 'AppNotificationRecord',
      _i2q09qvg.Community => 'Community',
      _ijrkiufj.CommunityAnnouncement => 'CommunityAnnouncement',
      _i7z6mi2x.CommutePreference => 'CommutePreference',
      _ikykwxrn.CommuterProfile => 'CommuterProfile',
      _i92vtdze.DriverOfferRecord => 'DriverOfferRecord',
      _i89vqjwo.BackupOutcomeDto => 'BackupOutcomeDto',
      _it2z1ggo.CampusChallengeDto => 'CampusChallengeDto',
      _iuoq1au7.CommunityDashboardDto => 'CommunityDashboardDto',
      _ivkp4ucr.LeaderboardEntryDto => 'LeaderboardEntryDto',
      _i3o5k9h1.MatchItemDto => 'MatchItemDto',
      _ijq7wkja.MatchSearchDto => 'MatchSearchDto',
      _ip86cuk3.PartnerRecommendationDto => 'PartnerRecommendationDto',
      _iaunbc73.RewardsDto => 'RewardsDto',
      _iacr3rzf.RideStateDto => 'RideStateDto',
      _ifo3a6fu.VoiceCommandDto => 'VoiceCommandDto',
      _it6c7dhx.WalletDto => 'WalletDto',
      _izw8z7ou.Greeting => 'Greeting',
      _igs2b102.PaymentRecord => 'PaymentRecord',
      _i4max5np.ReferralRecord => 'ReferralRecord',
      _iay6m7lf.ReliabilityEventRecord => 'ReliabilityEventRecord',
      _ildxpe3v.RewardRedemptionRecord => 'RewardRedemptionRecord',
      _iwdn8wnv.RideChatMessage => 'RideChatMessage',
      _io8m72ij.RideGroupRecord => 'RideGroupRecord',
      _idr1w5es.RideMemberRecord => 'RideMemberRecord',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('wayv.', '');
    }

    switch (data) {
      case _idh4b464.AppNotificationRecord():
        return 'AppNotificationRecord';
      case _i2q09qvg.Community():
        return 'Community';
      case _ijrkiufj.CommunityAnnouncement():
        return 'CommunityAnnouncement';
      case _i7z6mi2x.CommutePreference():
        return 'CommutePreference';
      case _ikykwxrn.CommuterProfile():
        return 'CommuterProfile';
      case _i92vtdze.DriverOfferRecord():
        return 'DriverOfferRecord';
      case _i89vqjwo.BackupOutcomeDto():
        return 'BackupOutcomeDto';
      case _it2z1ggo.CampusChallengeDto():
        return 'CampusChallengeDto';
      case _iuoq1au7.CommunityDashboardDto():
        return 'CommunityDashboardDto';
      case _ivkp4ucr.LeaderboardEntryDto():
        return 'LeaderboardEntryDto';
      case _i3o5k9h1.MatchItemDto():
        return 'MatchItemDto';
      case _ijq7wkja.MatchSearchDto():
        return 'MatchSearchDto';
      case _ip86cuk3.PartnerRecommendationDto():
        return 'PartnerRecommendationDto';
      case _iaunbc73.RewardsDto():
        return 'RewardsDto';
      case _iacr3rzf.RideStateDto():
        return 'RideStateDto';
      case _ifo3a6fu.VoiceCommandDto():
        return 'VoiceCommandDto';
      case _it6c7dhx.WalletDto():
        return 'WalletDto';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _igs2b102.PaymentRecord():
        return 'PaymentRecord';
      case _i4max5np.ReferralRecord():
        return 'ReferralRecord';
      case _iay6m7lf.ReliabilityEventRecord():
        return 'ReliabilityEventRecord';
      case _ildxpe3v.RewardRedemptionRecord():
        return 'RewardRedemptionRecord';
      case _iwdn8wnv.RideChatMessage():
        return 'RideChatMessage';
      case _io8m72ij.RideGroupRecord():
        return 'RideGroupRecord';
      case _idr1w5es.RideMemberRecord():
        return 'RideMemberRecord';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppNotificationRecord') {
      return deserialize<_idh4b464.AppNotificationRecord>(data['data']);
    }
    if (dataClassName == 'Community') {
      return deserialize<_i2q09qvg.Community>(data['data']);
    }
    if (dataClassName == 'CommunityAnnouncement') {
      return deserialize<_ijrkiufj.CommunityAnnouncement>(data['data']);
    }
    if (dataClassName == 'CommutePreference') {
      return deserialize<_i7z6mi2x.CommutePreference>(data['data']);
    }
    if (dataClassName == 'CommuterProfile') {
      return deserialize<_ikykwxrn.CommuterProfile>(data['data']);
    }
    if (dataClassName == 'DriverOfferRecord') {
      return deserialize<_i92vtdze.DriverOfferRecord>(data['data']);
    }
    if (dataClassName == 'BackupOutcomeDto') {
      return deserialize<_i89vqjwo.BackupOutcomeDto>(data['data']);
    }
    if (dataClassName == 'CampusChallengeDto') {
      return deserialize<_it2z1ggo.CampusChallengeDto>(data['data']);
    }
    if (dataClassName == 'CommunityDashboardDto') {
      return deserialize<_iuoq1au7.CommunityDashboardDto>(data['data']);
    }
    if (dataClassName == 'LeaderboardEntryDto') {
      return deserialize<_ivkp4ucr.LeaderboardEntryDto>(data['data']);
    }
    if (dataClassName == 'MatchItemDto') {
      return deserialize<_i3o5k9h1.MatchItemDto>(data['data']);
    }
    if (dataClassName == 'MatchSearchDto') {
      return deserialize<_ijq7wkja.MatchSearchDto>(data['data']);
    }
    if (dataClassName == 'PartnerRecommendationDto') {
      return deserialize<_ip86cuk3.PartnerRecommendationDto>(data['data']);
    }
    if (dataClassName == 'RewardsDto') {
      return deserialize<_iaunbc73.RewardsDto>(data['data']);
    }
    if (dataClassName == 'RideStateDto') {
      return deserialize<_iacr3rzf.RideStateDto>(data['data']);
    }
    if (dataClassName == 'VoiceCommandDto') {
      return deserialize<_ifo3a6fu.VoiceCommandDto>(data['data']);
    }
    if (dataClassName == 'WalletDto') {
      return deserialize<_it6c7dhx.WalletDto>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'PaymentRecord') {
      return deserialize<_igs2b102.PaymentRecord>(data['data']);
    }
    if (dataClassName == 'ReferralRecord') {
      return deserialize<_i4max5np.ReferralRecord>(data['data']);
    }
    if (dataClassName == 'ReliabilityEventRecord') {
      return deserialize<_iay6m7lf.ReliabilityEventRecord>(data['data']);
    }
    if (dataClassName == 'RewardRedemptionRecord') {
      return deserialize<_ildxpe3v.RewardRedemptionRecord>(data['data']);
    }
    if (dataClassName == 'RideChatMessage') {
      return deserialize<_iwdn8wnv.RideChatMessage>(data['data']);
    }
    if (dataClassName == 'RideGroupRecord') {
      return deserialize<_io8m72ij.RideGroupRecord>(data['data']);
    }
    if (dataClassName == 'RideMemberRecord') {
      return deserialize<_idr1w5es.RideMemberRecord>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('wayv', this);
    _iacc.Protocol().registerHostProtocol('wayv', this);
  }

  @override
  String getModuleName() => 'wayv';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:wayv_server/src/generated/app_notification_record.dart'
    as _ikxaop0d;
import 'package:wayv_server/src/generated/commuter_profile.dart' as _i8x0xqvz;
import 'package:wayv_server/src/generated/driver_offer_record.dart'
    as _iqczifif;
import 'package:wayv_server/src/generated/dtos/campus_challenge_dto.dart'
    as _ildygkd1;
import 'package:wayv_server/src/generated/dtos/partner_recommendation_dto.dart'
    as _i8u09yqm;
import 'package:wayv_server/src/generated/reliability_event_record.dart'
    as _i8n402wt;
import 'package:wayv_server/src/generated/ride_chat_message.dart' as _iwl0ssm6;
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
import 'future_calls_generated_models/pre_ride_reminder_future_call_check_commitment_model.dart'
    as _iafw8hdm;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_idh4b464.AppNotificationRecord>,
          _is.getType<_i2q09qvg.Community>,
          _is.getType<_ijrkiufj.CommunityAnnouncement>,
          _is.getType<_i7z6mi2x.CommutePreference>,
          _is.getType<_ikykwxrn.CommuterProfile>,
          _is.getType<_i92vtdze.DriverOfferRecord>,
          _is.getType<_i89vqjwo.BackupOutcomeDto>,
          _is.getType<_it2z1ggo.CampusChallengeDto>,
          _is.getType<_iuoq1au7.CommunityDashboardDto>,
          _is.getType<_ivkp4ucr.LeaderboardEntryDto>,
          _is.getType<_i3o5k9h1.MatchItemDto>,
          _is.getType<_ijq7wkja.MatchSearchDto>,
          _is.getType<_ip86cuk3.PartnerRecommendationDto>,
          _is.getType<_iaunbc73.RewardsDto>,
          _is.getType<_iacr3rzf.RideStateDto>,
          _is.getType<_ifo3a6fu.VoiceCommandDto>,
          _is.getType<_it6c7dhx.WalletDto>,
          _is.getType<_iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_igs2b102.PaymentRecord>,
          _is.getType<_i4max5np.ReferralRecord>,
          _is.getType<_iay6m7lf.ReliabilityEventRecord>,
          _is.getType<_ildxpe3v.RewardRedemptionRecord>,
          _is.getType<_iwdn8wnv.RideChatMessage>,
          _is.getType<_io8m72ij.RideGroupRecord>,
          _is.getType<_idr1w5es.RideMemberRecord>,
          _is.getType<_idh4b464.AppNotificationRecord?>,
          _is.getType<_i2q09qvg.Community?>,
          _is.getType<_ijrkiufj.CommunityAnnouncement?>,
          _is.getType<_i7z6mi2x.CommutePreference?>,
          _is.getType<_ikykwxrn.CommuterProfile?>,
          _is.getType<_i92vtdze.DriverOfferRecord?>,
          _is.getType<_i89vqjwo.BackupOutcomeDto?>,
          _is.getType<_it2z1ggo.CampusChallengeDto?>,
          _is.getType<_iuoq1au7.CommunityDashboardDto?>,
          _is.getType<_ivkp4ucr.LeaderboardEntryDto?>,
          _is.getType<_i3o5k9h1.MatchItemDto?>,
          _is.getType<_ijq7wkja.MatchSearchDto?>,
          _is.getType<_ip86cuk3.PartnerRecommendationDto?>,
          _is.getType<_iaunbc73.RewardsDto?>,
          _is.getType<_iacr3rzf.RideStateDto?>,
          _is.getType<_ifo3a6fu.VoiceCommandDto?>,
          _is.getType<_it6c7dhx.WalletDto?>,
          _is.getType<_iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_igs2b102.PaymentRecord?>,
          _is.getType<_i4max5np.ReferralRecord?>,
          _is.getType<_iay6m7lf.ReliabilityEventRecord?>,
          _is.getType<_ildxpe3v.RewardRedemptionRecord?>,
          _is.getType<_iwdn8wnv.RideChatMessage?>,
          _is.getType<_io8m72ij.RideGroupRecord?>,
          _is.getType<_idr1w5es.RideMemberRecord?>,
          _is.getType<List<String>>,
          _is.getType<List<_ijrkiufj.CommunityAnnouncement>>,
          _is.getType<List<_ikykwxrn.CommuterProfile>>,
          _is.getType<Map<String, double>>,
          _is.getType<List<_ivkp4ucr.LeaderboardEntryDto>>,
          _is.getType<List<_i3o5k9h1.MatchItemDto>>,
          _is.getType<List<_ildxpe3v.RewardRedemptionRecord>>,
          _is.getType<List<_idr1w5es.RideMemberRecord>>,
          _is.getType<List<_igs2b102.PaymentRecord>>,
          _is.getType<List<_i8x0xqvz.CommuterProfile>>,
          _is.getType<List<_ikxaop0d.AppNotificationRecord>>,
          _is.getType<List<_iqczifif.DriverOfferRecord>>,
          _is.getType<List<_i8u09yqm.PartnerRecommendationDto>>,
          _is.getType<List<_i8n402wt.ReliabilityEventRecord>>,
          _is.getType<List<_ildygkd1.CampusChallengeDto>>,
          _is.getType<List<_iwl0ssm6.RideChatMessage>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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
          'PreRideReminderFutureCallCheckCommitmentModel',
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_notification_record',
      dartName: 'AppNotificationRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'iconKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'read',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_notification_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'community',
      dartName: 'Community',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'allowedDomainsCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'monthlyRideGoal',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '2000',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'community__slug__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'community_announcement',
      dartName: 'CommunityAnnouncement',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'communitySlug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'community_announcement_slug_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'communitySlug',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'commute_preference',
      dartName: 'CommutePreference',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupPlaceId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dropPlaceId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'earliestMin',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'latestMin',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'recurringDaysCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'1,2,3,4,5\'',
        ),
        _isp.ColumnDefinition(
          name: 'vehicle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'car\'',
        ),
        _isp.ColumnDefinition(
          name: 'maxWalkMeters',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '400.0',
        ),
        _isp.ColumnDefinition(
          name: 'womenOnly',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'commute_preference__userKey__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'commuter_profile',
      dartName: 'CommuterProfile',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'initials',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'headline',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'gender',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'undisclosed\'',
        ),
        _isp.ColumnDefinition(
          name: 'communitySlug',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'communityEmail',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'communityVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'vehicle',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'plate',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'upiId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'kmPerLitre',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '16.0',
        ),
        _isp.ColumnDefinition(
          name: 'ratingSum',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '47',
        ),
        _isp.ColumnDefinition(
          name: 'ratingCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '10',
        ),
        _isp.ColumnDefinition(
          name: 'ridesShared',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'streakDays',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'sharedKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'savedRupees',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'ridesThisWeek',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'referralCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isAmbassador',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'hasStreakFreeze',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'commuter_profile__userKey__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'commuter_profile_community_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'communitySlug',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'driver_offer_record',
      dartName: 'DriverOfferRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'offerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'driverUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'driverName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'originLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'departureAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'seats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'car\'',
        ),
        _isp.ColumnDefinition(
          name: 'maxDetourMin',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '10',
        ),
        _isp.ColumnDefinition(
          name: 'gender',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'undisclosed\'',
        ),
        _isp.ColumnDefinition(
          name: 'womenOnly',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'recurringDaysCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'1,2,3,4,5\'',
        ),
        _isp.ColumnDefinition(
          name: 'kmPerLitre',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '16.0',
        ),
        _isp.ColumnDefinition(
          name: 'communitySlug',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'active',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'driver_offer_record__offerKey__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'offerKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'driver_offer_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverUserKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'driver_offer_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'active',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'payment_record',
      dartName: 'PaymentRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideGroupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'payerUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payeeUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payeeName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payeeUpiId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rideLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'disputeReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'adjustmentNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'payment_payer_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'payerUserKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'payment_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideGroupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'referral_record',
      dartName: 'ReferralRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'referrerUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'refereeUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'completedFirstRide',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'pointsAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'referral_referrer_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'referrerUserKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'referral_referee_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'refereeUserKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reliability_event_record',
      dartName: 'ReliabilityEventRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rideGroupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reliability_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reward_redemption_record',
      dartName: 'RewardRedemptionRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rewardTitle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pointsSpent',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reward_redemption_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_chat_message',
      dartName: 'RideChatMessage',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideGroupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'senderUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'senderName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_chat_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideGroupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_group_record',
      dartName: 'RideGroupRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'offerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'driverUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'confirmed\'',
        ),
        _isp.ColumnDefinition(
          name: 'rideCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'4821\'',
        ),
        _isp.ColumnDefinition(
          name: 'departureAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'originLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'originLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'tolls',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'parking',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '30.0',
        ),
        _isp.ColumnDefinition(
          name: 'totalKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'litres',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'fuelRupees',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'totalRupees',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'driverShareRupees',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'standbyCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'recurringDaysCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'confirmDeadlineAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_group_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverUserKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_group_stage_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'stage',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_member_record',
      dartName: 'RideMemberRecord',
      schema: 'public',
      module: 'wayv',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideGroupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'riderName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pickupEta',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'inCarKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'sharedRupees',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'detourRupees',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'totalRupees',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'committed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'noShow',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'ratingGiven',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_member_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideGroupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_member_rider_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'riderUserKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel) {
      return _iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel.fromJson(
            data,
          )
          as T;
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
    if (t == _is.getType<_idh4b464.AppNotificationRecord?>()) {
      return (data != null
              ? _idh4b464.AppNotificationRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2q09qvg.Community?>()) {
      return (data != null ? _i2q09qvg.Community.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijrkiufj.CommunityAnnouncement?>()) {
      return (data != null
              ? _ijrkiufj.CommunityAnnouncement.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7z6mi2x.CommutePreference?>()) {
      return (data != null ? _i7z6mi2x.CommutePreference.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikykwxrn.CommuterProfile?>()) {
      return (data != null ? _ikykwxrn.CommuterProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i92vtdze.DriverOfferRecord?>()) {
      return (data != null ? _i92vtdze.DriverOfferRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i89vqjwo.BackupOutcomeDto?>()) {
      return (data != null ? _i89vqjwo.BackupOutcomeDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it2z1ggo.CampusChallengeDto?>()) {
      return (data != null ? _it2z1ggo.CampusChallengeDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iuoq1au7.CommunityDashboardDto?>()) {
      return (data != null
              ? _iuoq1au7.CommunityDashboardDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivkp4ucr.LeaderboardEntryDto?>()) {
      return (data != null
              ? _ivkp4ucr.LeaderboardEntryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3o5k9h1.MatchItemDto?>()) {
      return (data != null ? _i3o5k9h1.MatchItemDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijq7wkja.MatchSearchDto?>()) {
      return (data != null ? _ijq7wkja.MatchSearchDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip86cuk3.PartnerRecommendationDto?>()) {
      return (data != null
              ? _ip86cuk3.PartnerRecommendationDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iaunbc73.RewardsDto?>()) {
      return (data != null ? _iaunbc73.RewardsDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iacr3rzf.RideStateDto?>()) {
      return (data != null ? _iacr3rzf.RideStateDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifo3a6fu.VoiceCommandDto?>()) {
      return (data != null ? _ifo3a6fu.VoiceCommandDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it6c7dhx.WalletDto?>()) {
      return (data != null ? _it6c7dhx.WalletDto.fromJson(data) : null) as T;
    }
    if (t ==
        _is
            .getType<
              _iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel?
            >()) {
      return (data != null
              ? _iafw8hdm
                    .PreRideReminderFutureCallCheckCommitmentModel.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_igs2b102.PaymentRecord?>()) {
      return (data != null ? _igs2b102.PaymentRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4max5np.ReferralRecord?>()) {
      return (data != null ? _i4max5np.ReferralRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iay6m7lf.ReliabilityEventRecord?>()) {
      return (data != null
              ? _iay6m7lf.ReliabilityEventRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ildxpe3v.RewardRedemptionRecord?>()) {
      return (data != null
              ? _ildxpe3v.RewardRedemptionRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwdn8wnv.RideChatMessage?>()) {
      return (data != null ? _iwdn8wnv.RideChatMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_io8m72ij.RideGroupRecord?>()) {
      return (data != null ? _io8m72ij.RideGroupRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idr1w5es.RideMemberRecord?>()) {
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
    if (t == List<_i8x0xqvz.CommuterProfile>) {
      return (data as List)
              .map((e) => deserialize<_i8x0xqvz.CommuterProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_ikxaop0d.AppNotificationRecord>) {
      return (data as List)
              .map((e) => deserialize<_ikxaop0d.AppNotificationRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_iqczifif.DriverOfferRecord>) {
      return (data as List)
              .map((e) => deserialize<_iqczifif.DriverOfferRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i8u09yqm.PartnerRecommendationDto>) {
      return (data as List)
              .map((e) => deserialize<_i8u09yqm.PartnerRecommendationDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i8n402wt.ReliabilityEventRecord>) {
      return (data as List)
              .map((e) => deserialize<_i8n402wt.ReliabilityEventRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_ildygkd1.CampusChallengeDto>) {
      return (data as List)
              .map((e) => deserialize<_ildygkd1.CampusChallengeDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iwl0ssm6.RideChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_iwl0ssm6.RideChatMessage>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel =>
        'PreRideReminderFutureCallCheckCommitmentModel',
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
      case _iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel():
        return 'PreRideReminderFutureCallCheckCommitmentModel';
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'PreRideReminderFutureCallCheckCommitmentModel') {
      return deserialize<
        _iafw8hdm.PreRideReminderFutureCallCheckCommitmentModel
      >(data['data']);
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('wayv', this);
    _iacs.Protocol().registerHostProtocol('wayv', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _idh4b464.AppNotificationRecord:
        return _idh4b464.AppNotificationRecord.t;
      case _i2q09qvg.Community:
        return _i2q09qvg.Community.t;
      case _ijrkiufj.CommunityAnnouncement:
        return _ijrkiufj.CommunityAnnouncement.t;
      case _i7z6mi2x.CommutePreference:
        return _i7z6mi2x.CommutePreference.t;
      case _ikykwxrn.CommuterProfile:
        return _ikykwxrn.CommuterProfile.t;
      case _i92vtdze.DriverOfferRecord:
        return _i92vtdze.DriverOfferRecord.t;
      case _igs2b102.PaymentRecord:
        return _igs2b102.PaymentRecord.t;
      case _i4max5np.ReferralRecord:
        return _i4max5np.ReferralRecord.t;
      case _iay6m7lf.ReliabilityEventRecord:
        return _iay6m7lf.ReliabilityEventRecord.t;
      case _ildxpe3v.RewardRedemptionRecord:
        return _ildxpe3v.RewardRedemptionRecord.t;
      case _iwdn8wnv.RideChatMessage:
        return _iwdn8wnv.RideChatMessage.t;
      case _io8m72ij.RideGroupRecord:
        return _io8m72ij.RideGroupRecord.t;
      case _idr1w5es.RideMemberRecord:
        return _idr1w5es.RideMemberRecord.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:wayv_server/src/generated/commute_preference.dart' as _i4f8yyda;
import 'package:wayv_server/src/generated/future_calls.dart' as _i8u9dxl4;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/bootstrap_endpoint.dart' as _ichzvi9e;
import '../endpoints/community_endpoint.dart' as _ijv9oep2;
import '../endpoints/commute_endpoint.dart' as _iqv6z7d8;
import '../endpoints/judge_endpoint.dart' as _iolgfhr8;
import '../endpoints/matching_endpoint.dart' as _ixatf4tg;
import '../endpoints/rewards_endpoint.dart' as _i8yqs4fz;
import '../endpoints/ride_endpoint.dart' as _irslfrr6;
import '../endpoints/voice_endpoint.dart' as _iq0gswfc;
import '../endpoints/wallet_endpoint.dart' as _iid0rsw0;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'bootstrap': _ichzvi9e.BootstrapEndpoint()
        ..initialize(
          server,
          'bootstrap',
          null,
        ),
      'community': _ijv9oep2.CommunityEndpoint()
        ..initialize(
          server,
          'community',
          null,
        ),
      'commute': _iqv6z7d8.CommuteEndpoint()
        ..initialize(
          server,
          'commute',
          null,
        ),
      'judge': _iolgfhr8.JudgeEndpoint()
        ..initialize(
          server,
          'judge',
          null,
        ),
      'matching': _ixatf4tg.MatchingEndpoint()
        ..initialize(
          server,
          'matching',
          null,
        ),
      'rewards': _i8yqs4fz.RewardsEndpoint()
        ..initialize(
          server,
          'rewards',
          null,
        ),
      'ride': _irslfrr6.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
      'voice': _iq0gswfc.VoiceEndpoint()
        ..initialize(
          server,
          'voice',
          null,
        ),
      'wallet': _iid0rsw0.WalletEndpoint()
        ..initialize(
          server,
          'wallet',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['bootstrap'] = _is.EndpointConnector(
      name: 'bootstrap',
      endpoint: endpoints['bootstrap']!,
      methodConnectors: {
        'seedAndGetProfile': _is.MethodConnector(
          name: 'seedAndGetProfile',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bootstrap'] as _ichzvi9e.BootstrapEndpoint)
                  .seedAndGetProfile(
                    session,
                    params['userKey'],
                  ),
        ),
        'listDemoPersonas': _is.MethodConnector(
          name: 'listDemoPersonas',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bootstrap'] as _ichzvi9e.BootstrapEndpoint)
                  .listDemoPersonas(session),
        ),
        'verifyCommunity': _is.MethodConnector(
          name: 'verifyCommunity',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bootstrap'] as _ichzvi9e.BootstrapEndpoint)
                  .verifyCommunity(
                    session,
                    params['userKey'],
                    params['email'],
                  ),
        ),
        'listNotifications': _is.MethodConnector(
          name: 'listNotifications',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bootstrap'] as _ichzvi9e.BootstrapEndpoint)
                  .listNotifications(
                    session,
                    params['userKey'],
                  ),
        ),
        'markAllNotificationsRead': _is.MethodConnector(
          name: 'markAllNotificationsRead',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bootstrap'] as _ichzvi9e.BootstrapEndpoint)
                  .markAllNotificationsRead(
                    session,
                    params['userKey'],
                  ),
        ),
      },
    );
    connectors['community'] = _is.EndpointConnector(
      name: 'community',
      endpoint: endpoints['community']!,
      methodConnectors: {
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['community'] as _ijv9oep2.CommunityEndpoint)
                  .getDashboard(
                    session,
                    params['userKey'],
                  ),
        ),
        'applyReferralCode': _is.MethodConnector(
          name: 'applyReferralCode',
          params: {
            'refereeUserKey': _is.ParameterDescription(
              name: 'refereeUserKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['community'] as _ijv9oep2.CommunityEndpoint)
                  .applyReferralCode(
                    session,
                    params['refereeUserKey'],
                    params['code'],
                  ),
        ),
        'postAnnouncement': _is.MethodConnector(
          name: 'postAnnouncement',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['community'] as _ijv9oep2.CommunityEndpoint)
                  .postAnnouncement(
                    session,
                    params['userKey'],
                    title: params['title'],
                    body: params['body'],
                  ),
        ),
      },
    );
    connectors['commute'] = _is.EndpointConnector(
      name: 'commute',
      endpoint: endpoints['commute']!,
      methodConnectors: {
        'getCommute': _is.MethodConnector(
          name: 'getCommute',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _iqv6z7d8.CommuteEndpoint)
                  .getCommute(
                    session,
                    params['userKey'],
                  ),
        ),
        'saveCommute': _is.MethodConnector(
          name: 'saveCommute',
          params: {
            'preference': _is.ParameterDescription(
              name: 'preference',
              type: _is.getType<_i4f8yyda.CommutePreference>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _iqv6z7d8.CommuteEndpoint)
                  .saveCommute(
                    session,
                    params['preference'],
                  ),
        ),
        'listActiveOffers': _is.MethodConnector(
          name: 'listActiveOffers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _iqv6z7d8.CommuteEndpoint)
                  .listActiveOffers(session),
        ),
        'publishOffer': _is.MethodConnector(
          name: 'publishOffer',
          params: {
            'driverUserKey': _is.ParameterDescription(
              name: 'driverUserKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originPlaceId': _is.ParameterDescription(
              name: 'originPlaceId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destPlaceId': _is.ParameterDescription(
              name: 'destPlaceId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'departureAt': _is.ParameterDescription(
              name: 'departureAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'seats': _is.ParameterDescription(
              name: 'seats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'vehicle': _is.ParameterDescription(
              name: 'vehicle',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'maxDetourMin': _is.ParameterDescription(
              name: 'maxDetourMin',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'womenOnly': _is.ParameterDescription(
              name: 'womenOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'recurringDaysCsv': _is.ParameterDescription(
              name: 'recurringDaysCsv',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['commute'] as _iqv6z7d8.CommuteEndpoint)
                  .publishOffer(
                    session,
                    params['driverUserKey'],
                    originPlaceId: params['originPlaceId'],
                    destPlaceId: params['destPlaceId'],
                    departureAt: params['departureAt'],
                    seats: params['seats'],
                    vehicle: params['vehicle'],
                    maxDetourMin: params['maxDetourMin'],
                    womenOnly: params['womenOnly'],
                    recurringDaysCsv: params['recurringDaysCsv'],
                  ),
        ),
      },
    );
    connectors['judge'] = _is.EndpointConnector(
      name: 'judge',
      endpoint: endpoints['judge']!,
      methodConnectors: {
        'current': _is.MethodConnector(
          name: 'current',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['judge'] as _iolgfhr8.JudgeEndpoint).current(
                    session,
                    params['rideGroupId'],
                  ),
        ),
        'driverCancels': _is.MethodConnector(
          name: 'driverCancels',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['judge'] as _iolgfhr8.JudgeEndpoint).driverCancels(
                    session,
                    params['rideGroupId'],
                  ),
        ),
        'resetDemo': _is.MethodConnector(
          name: 'resetDemo',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['judge'] as _iolgfhr8.JudgeEndpoint).resetDemo(
                    session,
                    params['code'],
                  ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['judge'] as _iolgfhr8.JudgeEndpoint).watch(
                session,
                params['rideGroupId'],
              ),
        ),
      },
    );
    connectors['matching'] = _is.EndpointConnector(
      name: 'matching',
      endpoint: endpoints['matching']!,
      methodConnectors: {
        'findMatches': _is.MethodConnector(
          name: 'findMatches',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .findMatches(
                    session,
                    params['userKey'],
                  ),
        ),
        'getRecommendations': _is.MethodConnector(
          name: 'getRecommendations',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .getRecommendations(
                    session,
                    params['userKey'],
                  ),
        ),
      },
    );
    connectors['rewards'] = _is.EndpointConnector(
      name: 'rewards',
      endpoint: endpoints['rewards']!,
      methodConnectors: {
        'getRewards': _is.MethodConnector(
          name: 'getRewards',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .getRewards(
                    session,
                    params['userKey'],
                  ),
        ),
        'getReliabilityHistory': _is.MethodConnector(
          name: 'getReliabilityHistory',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .getReliabilityHistory(
                    session,
                    params['userKey'],
                  ),
        ),
        'redeemReward': _is.MethodConnector(
          name: 'redeemReward',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rewardTitle': _is.ParameterDescription(
              name: 'rewardTitle',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'cost': _is.ParameterDescription(
              name: 'cost',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .redeemReward(
                    session,
                    params['userKey'],
                    rewardTitle: params['rewardTitle'],
                    cost: params['cost'],
                  ),
        ),
        'getInterCampusChallenges': _is.MethodConnector(
          name: 'getInterCampusChallenges',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rewards'] as _i8yqs4fz.RewardsEndpoint)
                  .getInterCampusChallenges(session),
        ),
      },
    );
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'getActiveRide': _is.MethodConnector(
          name: 'getActiveRide',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).getActiveRide(
                    session,
                    params['userKey'],
                  ),
        ),
        'listRideMessages': _is.MethodConnector(
          name: 'listRideMessages',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .listRideMessages(
                    session,
                    params['rideGroupId'],
                  ),
        ),
        'sendRideMessage': _is.MethodConnector(
          name: 'sendRideMessage',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'senderUserKey': _is.ParameterDescription(
              name: 'senderUserKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).sendRideMessage(
                    session,
                    params['rideGroupId'],
                    params['senderUserKey'],
                    params['text'],
                  ),
        ),
        'triggerPreRideReminder': _is.MethodConnector(
          name: 'triggerPreRideReminder',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .triggerPreRideReminder(
                    session,
                    params['rideGroupId'],
                  ),
        ),
        'confirmRide': _is.MethodConnector(
          name: 'confirmRide',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'offerKey': _is.ParameterDescription(
              name: 'offerKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).confirmRide(
                    session,
                    params['userKey'],
                    params['offerKey'],
                  ),
        ),
        'formDriverGroup': _is.MethodConnector(
          name: 'formDriverGroup',
          params: {
            'driverUserKey': _is.ParameterDescription(
              name: 'driverUserKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).formDriverGroup(
                    session,
                    params['driverUserKey'],
                  ),
        ),
        'updateTripCosts': _is.MethodConnector(
          name: 'updateTripCosts',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'tolls': _is.ParameterDescription(
              name: 'tolls',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'parking': _is.ParameterDescription(
              name: 'parking',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).updateTripCosts(
                    session,
                    params['rideGroupId'],
                    tolls: params['tolls'],
                    parking: params['parking'],
                  ),
        ),
        'commitAttendance': _is.MethodConnector(
          name: 'commitAttendance',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .commitAttendance(
                    session,
                    params['rideGroupId'],
                    params['userKey'],
                  ),
        ),
        'advanceStage': _is.MethodConnector(
          name: 'advanceStage',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).advanceStage(
                    session,
                    params['rideGroupId'],
                  ),
        ),
        'reportNoShow': _is.MethodConnector(
          name: 'reportNoShow',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetUserKey': _is.ParameterDescription(
              name: 'targetUserKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).reportNoShow(
                    session,
                    params['rideGroupId'],
                    params['targetUserKey'],
                  ),
        ),
        'rateRide': _is.MethodConnector(
          name: 'rateRide',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'raterUserKey': _is.ParameterDescription(
              name: 'raterUserKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'stars': _is.ParameterDescription(
              name: 'stars',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint).rateRide(
                session,
                params['rideGroupId'],
                params['raterUserKey'],
                params['stars'],
              ),
        ),
        'cancelRider': _is.MethodConnector(
          name: 'cancelRider',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cancelledRiderKey': _is.ParameterDescription(
              name: 'cancelledRiderKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).cancelRider(
                    session,
                    params['rideGroupId'],
                    params['cancelledRiderKey'],
                  ),
        ),
        'cancelDriver': _is.MethodConnector(
          name: 'cancelDriver',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'riderUserKey': _is.ParameterDescription(
              name: 'riderUserKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).cancelDriver(
                    session,
                    params['rideGroupId'],
                    params['riderUserKey'],
                  ),
        ),
        'watchRide': _is.MethodStreamConnector(
          name: 'watchRide',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['ride'] as _irslfrr6.RideEndpoint).watchRide(
                session,
                params['rideGroupId'],
              ),
        ),
        'watchRideChat': _is.MethodStreamConnector(
          name: 'watchRideChat',
          params: {
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['ride'] as _irslfrr6.RideEndpoint).watchRideChat(
                session,
                params['rideGroupId'],
              ),
        ),
      },
    );
    connectors['voice'] = _is.EndpointConnector(
      name: 'voice',
      endpoint: endpoints['voice']!,
      methodConnectors: {
        'command': _is.MethodConnector(
          name: 'command',
          params: {
            'audio': _is.ParameterDescription(
              name: 'audio',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voice'] as _iq0gswfc.VoiceEndpoint).command(
                    session,
                    params['audio'],
                    params['fileName'],
                    params['userKey'],
                    params['rideGroupId'],
                  ),
        ),
        'typedCommand': _is.MethodConnector(
          name: 'typedCommand',
          params: {
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rideGroupId': _is.ParameterDescription(
              name: 'rideGroupId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voice'] as _iq0gswfc.VoiceEndpoint).typedCommand(
                    session,
                    params['text'],
                    params['userKey'],
                    params['rideGroupId'],
                  ),
        ),
      },
    );
    connectors['wallet'] = _is.EndpointConnector(
      name: 'wallet',
      endpoint: endpoints['wallet']!,
      methodConnectors: {
        'getWallet': _is.MethodConnector(
          name: 'getWallet',
          params: {
            'userKey': _is.ParameterDescription(
              name: 'userKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).getWallet(
                    session,
                    params['userKey'],
                  ),
        ),
        'markPaid': _is.MethodConnector(
          name: 'markPaid',
          params: {
            'paymentId': _is.ParameterDescription(
              name: 'paymentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).markPaid(
                    session,
                    params['paymentId'],
                  ),
        ),
        'markFailed': _is.MethodConnector(
          name: 'markFailed',
          params: {
            'paymentId': _is.ParameterDescription(
              name: 'paymentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).markFailed(
                    session,
                    params['paymentId'],
                  ),
        ),
        'raiseDispute': _is.MethodConnector(
          name: 'raiseDispute',
          params: {
            'paymentId': _is.ParameterDescription(
              name: 'paymentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wallet'] as _iid0rsw0.WalletEndpoint)
                  .raiseDispute(
                    session,
                    params['paymentId'],
                    params['reason'],
                  ),
        ),
        'refundOrAdjust': _is.MethodConnector(
          name: 'refundOrAdjust',
          params: {
            'paymentId': _is.ParameterDescription(
              name: 'paymentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'adjustedAmount': _is.ParameterDescription(
              name: 'adjustedAmount',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wallet'] as _iid0rsw0.WalletEndpoint)
                  .refundOrAdjust(
                    session,
                    params['paymentId'],
                    adjustedAmount: params['adjustedAmount'],
                    note: params['note'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _i8u9dxl4.FutureCalls();
  }
}

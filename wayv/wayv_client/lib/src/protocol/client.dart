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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:wayv_client/src/protocol/app_notification_record.dart'
    as _is5m46wl;
import 'package:wayv_client/src/protocol/community_announcement.dart'
    as _iypljc5d;
import 'package:wayv_client/src/protocol/commute_preference.dart' as _im65s7wk;
import 'package:wayv_client/src/protocol/commuter_profile.dart' as _ic84x7nt;
import 'package:wayv_client/src/protocol/driver_offer_record.dart' as _i8nmolq0;
import 'package:wayv_client/src/protocol/dtos/backup_outcome_dto.dart'
    as _i3fo78q1;
import 'package:wayv_client/src/protocol/dtos/campus_challenge_dto.dart'
    as _idliv6p1;
import 'package:wayv_client/src/protocol/dtos/community_dashboard_dto.dart'
    as _ij6lzz6k;
import 'package:wayv_client/src/protocol/dtos/match_search_dto.dart'
    as _iuwib7vn;
import 'package:wayv_client/src/protocol/dtos/partner_recommendation_dto.dart'
    as _ih3hei98;
import 'package:wayv_client/src/protocol/dtos/rewards_dto.dart' as _iq6jto41;
import 'package:wayv_client/src/protocol/dtos/ride_state_dto.dart' as _is3a799z;
import 'package:wayv_client/src/protocol/dtos/voice_command_dto.dart'
    as _ir8iarvg;
import 'package:wayv_client/src/protocol/dtos/wallet_dto.dart' as _iqi530gx;
import 'package:wayv_client/src/protocol/greetings/greeting.dart' as _i1rg0hl9;
import 'package:wayv_client/src/protocol/payment_record.dart' as _i31a2t2b;
import 'package:wayv_client/src/protocol/referral_record.dart' as _irwc55ib;
import 'package:wayv_client/src/protocol/reliability_event_record.dart'
    as _isbjl6ps;
import 'package:wayv_client/src/protocol/reward_redemption_record.dart'
    as _ijrq274t;
import 'package:wayv_client/src/protocol/ride_chat_message.dart' as _i77emgkc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Bootstraps the seeded demo world, profile hydration, and institutional
/// community verification (PS-4).
/// {@category Endpoint}
class EndpointBootstrap extends _isc.EndpointRef {
  EndpointBootstrap(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'bootstrap';

  _ida.Future<_ic84x7nt.CommuterProfile> seedAndGetProfile(String userKey) =>
      caller.callServerEndpoint<_ic84x7nt.CommuterProfile>(
        'bootstrap',
        'seedAndGetProfile',
        {'userKey': userKey},
      );

  _ida.Future<List<_ic84x7nt.CommuterProfile>> listDemoPersonas() =>
      caller.callServerEndpoint<List<_ic84x7nt.CommuterProfile>>(
        'bootstrap',
        'listDemoPersonas',
        {},
      );

  _ida.Future<_ic84x7nt.CommuterProfile> verifyCommunity(
    String userKey,
    String email,
  ) => caller.callServerEndpoint<_ic84x7nt.CommuterProfile>(
    'bootstrap',
    'verifyCommunity',
    {
      'userKey': userKey,
      'email': email,
    },
  );

  _ida.Future<List<_is5m46wl.AppNotificationRecord>> listNotifications(
    String userKey,
  ) => caller.callServerEndpoint<List<_is5m46wl.AppNotificationRecord>>(
    'bootstrap',
    'listNotifications',
    {'userKey': userKey},
  );

  _ida.Future<void> markAllNotificationsRead(String userKey) =>
      caller.callServerEndpoint<void>(
        'bootstrap',
        'markAllNotificationsRead',
        {'userKey': userKey},
      );
}

/// Verified communities, announcements, ambassadors, demand density, and
/// referral tracking (PS-4).
/// {@category Endpoint}
class EndpointCommunity extends _isc.EndpointRef {
  EndpointCommunity(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'community';

  _ida.Future<_ij6lzz6k.CommunityDashboardDto> getDashboard(String userKey) =>
      caller.callServerEndpoint<_ij6lzz6k.CommunityDashboardDto>(
        'community',
        'getDashboard',
        {'userKey': userKey},
      );

  /// Applies a friend's referral code; reward points are unlocked only after
  /// the referred user completes their first shared ride (PS-4 & PS-5).
  _ida.Future<_irwc55ib.ReferralRecord> applyReferralCode(
    String refereeUserKey,
    String code,
  ) => caller.callServerEndpoint<_irwc55ib.ReferralRecord>(
    'community',
    'applyReferralCode',
    {
      'refereeUserKey': refereeUserKey,
      'code': code,
    },
  );

  /// Posts a new community announcement (Campus Ambassadors, PS-4).
  _ida.Future<_iypljc5d.CommunityAnnouncement> postAnnouncement(
    String userKey, {
    required String title,
    required String body,
  }) => caller.callServerEndpoint<_iypljc5d.CommunityAnnouncement>(
    'community',
    'postAnnouncement',
    {
      'userKey': userKey,
      'title': title,
      'body': body,
    },
  );
}

/// Manages saved commuter preferences and driver offers (PS-1).
/// {@category Endpoint}
class EndpointCommute extends _isc.EndpointRef {
  EndpointCommute(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'commute';

  _ida.Future<_im65s7wk.CommutePreference> getCommute(String userKey) =>
      caller.callServerEndpoint<_im65s7wk.CommutePreference>(
        'commute',
        'getCommute',
        {'userKey': userKey},
      );

  _ida.Future<_im65s7wk.CommutePreference> saveCommute(
    _im65s7wk.CommutePreference preference,
  ) => caller.callServerEndpoint<_im65s7wk.CommutePreference>(
    'commute',
    'saveCommute',
    {'preference': preference},
  );

  _ida.Future<List<_i8nmolq0.DriverOfferRecord>> listActiveOffers() =>
      caller.callServerEndpoint<List<_i8nmolq0.DriverOfferRecord>>(
        'commute',
        'listActiveOffers',
        {},
      );

  /// Publishes or updates a driver's ride offer (PS-1).
  _ida.Future<_i8nmolq0.DriverOfferRecord> publishOffer(
    String driverUserKey, {
    required String originPlaceId,
    required String destPlaceId,
    required DateTime departureAt,
    required int seats,
    required String vehicle,
    required int maxDetourMin,
    required bool womenOnly,
    required String recurringDaysCsv,
  }) => caller.callServerEndpoint<_i8nmolq0.DriverOfferRecord>(
    'commute',
    'publishOffer',
    {
      'driverUserKey': driverUserKey,
      'originPlaceId': originPlaceId,
      'destPlaceId': destPlaceId,
      'departureAt': departureAt,
      'seats': seats,
      'vehicle': vehicle,
      'maxDetourMin': maxDetourMin,
      'womenOnly': womenOnly,
      'recurringDaysCsv': recurringDaysCsv,
    },
  );
}

/// Public, sign-in-free view for judges who scan the QR code on stage.
///
/// Scoped to the seeded demo ride only: every call checks that the ride
/// involves one of the demo personas, and the only write a judge can make is
/// "driver cancels", which runs the real backup-matching flow.
/// {@category Endpoint}
class EndpointJudge extends _isc.EndpointRef {
  EndpointJudge(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'judge';

  /// Live ride state, pushed on every change (same stream the phones use).
  _ida.Stream<_is3a799z.RideStateDto> watch(int rideGroupId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_is3a799z.RideStateDto>,
        _is3a799z.RideStateDto
      >(
        'judge',
        'watch',
        {'rideGroupId': rideGroupId},
        {},
      );

  /// One-off read, also used to follow a rider onto their backup ride.
  _ida.Future<_is3a799z.RideStateDto> current(int rideGroupId) =>
      caller.callServerEndpoint<_is3a799z.RideStateDto>(
        'judge',
        'current',
        {'rideGroupId': rideGroupId},
      );

  /// The big red button: the driver drops out and Wayv re-homes the demo
  /// rider onto the best backup driver. Idempotent when several judges tap.
  _ida.Future<_i3fo78q1.BackupOutcomeDto> driverCancels(int rideGroupId) =>
      caller.callServerEndpoint<_i3fo78q1.BackupOutcomeDto>(
        'judge',
        'driverCancels',
        {'rideGroupId': rideGroupId},
      );

  /// Clears every ride, its chat, payments and reliability events, and puts
  /// the demo personas' commutes back, so a demo starts from a clean slate. On a local development or test server it
  /// needs nothing; anywhere else [code] must match the `demoResetCode` password,
  /// and if that password isn't set the reset is switched off.
  _ida.Future<int> resetDemo(String code) => caller.callServerEndpoint<int>(
    'judge',
    'resetDemo',
    {'code': code},
  );
}

/// Server-side ride matching & personalised partner recommendations (PS-1, PS-4, PS-5).
/// {@category Endpoint}
class EndpointMatching extends _isc.EndpointRef {
  EndpointMatching(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'matching';

  _ida.Future<_iuwib7vn.MatchSearchDto> findMatches(String userKey) =>
      caller.callServerEndpoint<_iuwib7vn.MatchSearchDto>(
        'matching',
        'findMatches',
        {'userKey': userKey},
      );

  /// Computes personalised partner recommendations from past completed rides
  /// and recurring commute overlap (PS-1 & PS-5).
  _ida.Future<List<_ih3hei98.PartnerRecommendationDto>> getRecommendations(
    String userKey,
  ) => caller.callServerEndpoint<List<_ih3hei98.PartnerRecommendationDto>>(
    'matching',
    'getRecommendations',
    {'userKey': userKey},
  );
}

/// Gamification, streaks, reliability history, leaderboards & redemptions (PS-3, PS-5).
/// {@category Endpoint}
class EndpointRewards extends _isc.EndpointRef {
  EndpointRewards(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rewards';

  _ida.Future<_iq6jto41.RewardsDto> getRewards(String userKey) =>
      caller.callServerEndpoint<_iq6jto41.RewardsDto>(
        'rewards',
        'getRewards',
        {'userKey': userKey},
      );

  _ida.Future<List<_isbjl6ps.ReliabilityEventRecord>> getReliabilityHistory(
    String userKey,
  ) => caller.callServerEndpoint<List<_isbjl6ps.ReliabilityEventRecord>>(
    'rewards',
    'getReliabilityHistory',
    {'userKey': userKey},
  );

  _ida.Future<_ijrq274t.RewardRedemptionRecord> redeemReward(
    String userKey, {
    required String rewardTitle,
    required int cost,
  }) => caller.callServerEndpoint<_ijrq274t.RewardRedemptionRecord>(
    'rewards',
    'redeemReward',
    {
      'userKey': userKey,
      'rewardTitle': rewardTitle,
      'cost': cost,
    },
  );

  /// Live inter-campus challenge standings aggregated from PostgreSQL (PS-4 & PS-5).
  _ida.Future<List<_idliv6p1.CampusChallengeDto>> getInterCampusChallenges() =>
      caller.callServerEndpoint<List<_idliv6p1.CampusChallengeDto>>(
        'rewards',
        'getInterCampusChallenges',
        {},
      );
}

/// Ride lifecycle, live updates, cost-share recalculation, no-show reporting,
/// in-ride group chat, and automated backup matching (PS-1, PS-2, PS-3, PS-5).
/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  _ida.Future<_is3a799z.RideStateDto?> getActiveRide(String userKey) =>
      caller.callServerEndpoint<_is3a799z.RideStateDto?>(
        'ride',
        'getActiveRide',
        {'userKey': userKey},
      );

  /// Real-time Serverpod stream pushing every ride update to all participants.
  _ida.Stream<_is3a799z.RideStateDto> watchRide(int rideGroupId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_is3a799z.RideStateDto>,
        _is3a799z.RideStateDto
      >(
        'ride',
        'watchRide',
        {'rideGroupId': rideGroupId},
        {},
      );

  /// Lists persisted in-ride chat messages for [rideGroupId].
  _ida.Future<List<_i77emgkc.RideChatMessage>> listRideMessages(
    int rideGroupId,
  ) => caller.callServerEndpoint<List<_i77emgkc.RideChatMessage>>(
    'ride',
    'listRideMessages',
    {'rideGroupId': rideGroupId},
  );

  /// Sends a real-time chat message to everyone in [rideGroupId].
  _ida.Future<_i77emgkc.RideChatMessage> sendRideMessage(
    int rideGroupId,
    String senderUserKey,
    String text,
  ) => caller.callServerEndpoint<_i77emgkc.RideChatMessage>(
    'ride',
    'sendRideMessage',
    {
      'rideGroupId': rideGroupId,
      'senderUserKey': senderUserKey,
      'text': text,
    },
  );

  /// Real-time Serverpod stream for in-ride group chat messages.
  _ida.Stream<_i77emgkc.RideChatMessage> watchRideChat(int rideGroupId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i77emgkc.RideChatMessage>,
        _i77emgkc.RideChatMessage
      >(
        'ride',
        'watchRideChat',
        {'rideGroupId': rideGroupId},
        {},
      );

  /// Triggers the pre-ride T-30 commitment check immediately (or via FutureCall).
  _ida.Future<int> triggerPreRideReminder(int rideGroupId) =>
      caller.callServerEndpoint<int>(
        'ride',
        'triggerPreRideReminder',
        {'rideGroupId': rideGroupId},
      );

  /// Rider confirms a driver match; server forms the full carpool group and
  /// computes exact cost-share fares.
  _ida.Future<_is3a799z.RideStateDto> confirmRide(
    String userKey,
    String offerKey,
  ) => caller.callServerEndpoint<_is3a799z.RideStateDto>(
    'ride',
    'confirmRide',
    {
      'userKey': userKey,
      'offerKey': offerKey,
    },
  );

  /// Driver forms a ride group automatically from matching riders.
  _ida.Future<_is3a799z.RideStateDto> formDriverGroup(String driverUserKey) =>
      caller.callServerEndpoint<_is3a799z.RideStateDto>(
        'ride',
        'formDriverGroup',
        {'driverUserKey': driverUserKey},
      );

  /// Updates tolls and parking on an active ride and recomputes every share (PS-2).
  _ida.Future<_is3a799z.RideStateDto> updateTripCosts(
    int rideGroupId, {
    required double tolls,
    required double parking,
  }) => caller.callServerEndpoint<_is3a799z.RideStateDto>(
    'ride',
    'updateTripCosts',
    {
      'rideGroupId': rideGroupId,
      'tolls': tolls,
      'parking': parking,
    },
  );

  /// Pre-ride confirmation by a participant (PS-3).
  _ida.Future<_is3a799z.RideStateDto> commitAttendance(
    int rideGroupId,
    String userKey,
  ) => caller.callServerEndpoint<_is3a799z.RideStateDto>(
    'ride',
    'commitAttendance',
    {
      'rideGroupId': rideGroupId,
      'userKey': userKey,
    },
  );

  /// Advances ride stage; on completion, updates streaks, points, CO2,
  /// savings, weekly challenges, reliability, payments, and referral rewards.
  _ida.Future<_is3a799z.RideStateDto> advanceStage(int rideGroupId) =>
      caller.callServerEndpoint<_is3a799z.RideStateDto>(
        'ride',
        'advanceStage',
        {'rideGroupId': rideGroupId},
      );

  /// Marks a participant as no-show and records the reliability penalty (PS-3).
  _ida.Future<_is3a799z.RideStateDto> reportNoShow(
    int rideGroupId,
    String targetUserKey,
  ) => caller.callServerEndpoint<_is3a799z.RideStateDto>(
    'ride',
    'reportNoShow',
    {
      'rideGroupId': rideGroupId,
      'targetUserKey': targetUserKey,
    },
  );

  /// Submits a 1..5 star rating for the ride and updates the driver's average (PS-3).
  _ida.Future<void> rateRide(
    int rideGroupId,
    String raterUserKey,
    int stars,
  ) => caller.callServerEndpoint<void>(
    'ride',
    'rateRide',
    {
      'rideGroupId': rideGroupId,
      'raterUserKey': raterUserKey,
      'stars': stars,
    },
  );

  /// Co-rider drops out: removes rider, fills seat from standby, updates fares (PS-1, PS-3).
  _ida.Future<_i3fo78q1.BackupOutcomeDto> cancelRider(
    int rideGroupId,
    String cancelledRiderKey,
  ) => caller.callServerEndpoint<_i3fo78q1.BackupOutcomeDto>(
    'ride',
    'cancelRider',
    {
      'rideGroupId': rideGroupId,
      'cancelledRiderKey': cancelledRiderKey,
    },
  );

  /// Driver drops out: records late cancellation, refunds pending payments,
  /// and automatically re-homes [riderUserKey] onto the best backup driver (PS-1, PS-2, PS-3).
  ///
  /// Afterwards the cancelled ride is broadcast on its own channel, so every
  /// phone and judge screen still watching it learns at once and can follow
  /// the rider onto the backup ride.
  _ida.Future<_i3fo78q1.BackupOutcomeDto> cancelDriver(
    int rideGroupId,
    String riderUserKey,
  ) => caller.callServerEndpoint<_i3fo78q1.BackupOutcomeDto>(
    'ride',
    'cancelDriver',
    {
      'rideGroupId': rideGroupId,
      'riderUserKey': riderUserKey,
    },
  );
}

/// Hands-free ride control: a commuter holds the mic, speaks in English,
/// Hindi or Telugu, Gnani Vachana transcribes it, and the command runs
/// through the same ride logic the buttons use, so every phone watching the
/// ride updates live.
/// {@category Endpoint}
class EndpointVoice extends _isc.EndpointRef {
  EndpointVoice(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'voice';

  /// Transcribes [audio] with Gnani and executes the spoken command for
  /// [userKey] on [rideGroupId] (or the speaker's active ride when null).
  _ida.Future<_ir8iarvg.VoiceCommandDto> command(
    _idt.ByteData audio,
    String fileName,
    String userKey,
    int? rideGroupId,
  ) => caller.callServerEndpoint<_ir8iarvg.VoiceCommandDto>(
    'voice',
    'command',
    {
      'audio': audio,
      'fileName': fileName,
      'userKey': userKey,
      'rideGroupId': rideGroupId,
    },
  );

  /// Typed fallback for noisy venues: same intents, no audio.
  _ida.Future<_ir8iarvg.VoiceCommandDto> typedCommand(
    String text,
    String userKey,
    int? rideGroupId,
  ) => caller.callServerEndpoint<_ir8iarvg.VoiceCommandDto>(
    'voice',
    'typedCommand',
    {
      'text': text,
      'userKey': userKey,
      'rideGroupId': rideGroupId,
    },
  );
}

/// Cost-share payment tracking, disputes, refunds & fare adjustments (PS-2).
/// {@category Endpoint}
class EndpointWallet extends _isc.EndpointRef {
  EndpointWallet(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'wallet';

  _ida.Future<_iqi530gx.WalletDto> getWallet(String userKey) =>
      caller.callServerEndpoint<_iqi530gx.WalletDto>(
        'wallet',
        'getWallet',
        {'userKey': userKey},
      );

  _ida.Future<_i31a2t2b.PaymentRecord> markPaid(int paymentId) =>
      caller.callServerEndpoint<_i31a2t2b.PaymentRecord>(
        'wallet',
        'markPaid',
        {'paymentId': paymentId},
      );

  _ida.Future<_i31a2t2b.PaymentRecord> markFailed(int paymentId) =>
      caller.callServerEndpoint<_i31a2t2b.PaymentRecord>(
        'wallet',
        'markFailed',
        {'paymentId': paymentId},
      );

  _ida.Future<_i31a2t2b.PaymentRecord> raiseDispute(
    int paymentId,
    String reason,
  ) => caller.callServerEndpoint<_i31a2t2b.PaymentRecord>(
    'wallet',
    'raiseDispute',
    {
      'paymentId': paymentId,
      'reason': reason,
    },
  );

  /// Processes a refund or fare adjustment for a disputed or cancelled ride (PS-2).
  _ida.Future<_i31a2t2b.PaymentRecord> refundOrAdjust(
    int paymentId, {
    int? adjustedAmount,
    required String note,
  }) => caller.callServerEndpoint<_i31a2t2b.PaymentRecord>(
    'wallet',
    'refundOrAdjust',
    {
      'paymentId': paymentId,
      'adjustedAmount': adjustedAmount,
      'note': note,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i1rg0hl9.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i1rg0hl9.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointBootstrap bootstrap = EndpointBootstrap(this);

  late final EndpointCommunity community = EndpointCommunity(this);

  late final EndpointCommute commute = EndpointCommute(this);

  late final EndpointJudge judge = EndpointJudge(this);

  late final EndpointMatching matching = EndpointMatching(this);

  late final EndpointRewards rewards = EndpointRewards(this);

  late final EndpointRide ride = EndpointRide(this);

  late final EndpointVoice voice = EndpointVoice(this);

  late final EndpointWallet wallet = EndpointWallet(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'bootstrap': bootstrap,
    'community': community,
    'commute': commute,
    'judge': judge,
    'matching': matching,
    'rewards': rewards,
    'ride': ride,
    'voice': voice,
    'wallet': wallet,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

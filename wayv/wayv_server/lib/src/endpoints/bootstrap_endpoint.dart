import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';

/// Bootstraps the seeded demo world, profile hydration, and institutional
/// community verification (PS-4).
class BootstrapEndpoint extends Endpoint {
  Future<CommuterProfile> seedAndGetProfile(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    if (profile != null) return profile;
    return CommuterProfile.db.insertRow(
      session,
      CommuterProfile(
        userKey: userKey,
        name: 'Commuter',
        initials: 'CO',
        headline: 'Daily commuter',
        referralCode: 'WAYV-${userKey.toUpperCase()}',
      ),
    );
  }

  Future<List<CommuterProfile>> listDemoPersonas(Session session) async {
    await DemoSeedService.ensureSeeded(session);
    return CommuterProfile.db.find(
      session,
      where: (t) => t.userKey.inSet(const {'u_rohit', 'u_asha', 'u_priya'}),
      orderBy: (t) => t.id,
    );
  }

  Future<CommuterProfile> verifyCommunity(
    Session session,
    String userKey,
    String email,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final normalized = email.trim().toLowerCase();
    final parts = normalized.split('@');
    if (parts.length != 2 || parts[0].isEmpty) {
      throw ArgumentError('Enter a valid college or work email address');
    }
    final domain = parts[1];
    final communities = await Community.db.find(session);
    Community? matched;
    for (final c in communities) {
      final allowed = c.allowedDomainsCsv
          .split(',')
          .map((d) => d.trim().toLowerCase())
          .toSet();
      if (allowed.contains(domain)) {
        matched = c;
        break;
      }
    }
    if (matched == null) {
      throw ArgumentError(
        'Domain @$domain is not registered. Use @northfield.edu.in or @northfieldlabs.com',
      );
    }

    final profile = await seedAndGetProfile(session, userKey);
    final updated = profile.copyWith(
      communitySlug: matched.slug,
      communityEmail: normalized,
      communityVerified: true,
    );
    await CommuterProfile.db.updateRow(session, updated);
    await AppNotificationRecord.db.insertRow(
      session,
      AppNotificationRecord(
        userKey: userKey,
        iconKey: 'verified',
        title: 'Community verified',
        body: 'You can now match with ${matched.name} commuters first.',
      ),
    );
    return updated;
  }

  Future<List<AppNotificationRecord>> listNotifications(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    return AppNotificationRecord.db.find(
      session,
      where: (t) => t.userKey.equals(userKey),
      orderBy: (t) => t.createdAt.desc(),
      limit: 40,
    );
  }

  Future<void> markAllNotificationsRead(
    Session session,
    String userKey,
  ) async {
    final unread = await AppNotificationRecord.db.find(
      session,
      where: (t) => t.userKey.equals(userKey) & t.read.equals(false),
    );
    for (final n in unread) {
      await AppNotificationRecord.db.updateRow(session, n.copyWith(read: true));
    }
  }
}

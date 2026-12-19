/// Things that happen on a ride and move a reliability score.
enum ReliabilityEventType {
  onTime(1.0, 'Arrived on time'),
  late(0.7, 'Arrived more than 5 min late'),
  cancelledEarly(0.8, 'Cancelled more than 2 h before'),
  cancelledLate(0.3, 'Cancelled within 2 h of departure'),
  noShow(0.0, 'Did not show up'),
  emergency(1.0, 'Emergency cancellation (not counted against you)');

  /// Value of this outcome, 0 to 1.
  final double value;
  final String label;
  const ReliabilityEventType(this.value, this.label);
}

class ReliabilityEvent {
  final ReliabilityEventType type;
  final DateTime at;
  const ReliabilityEvent(this.type, this.at);
}

class ScoredEvent {
  final ReliabilityEvent event;

  /// The type actually applied: an emergency over the monthly cap counts as
  /// a late cancellation.
  final ReliabilityEventType applied;
  final double scoreAfter;
  final double change;

  const ScoredEvent(this.event, this.applied, this.scoreAfter, this.change);

  String get explanation {
    final pts = (change * 100).toStringAsFixed(1);
    final sign = change >= 0 ? '+' : '';
    final capped =
        applied != event.type ? ' (over the 1 emergency a month limit)' : '';
    return '${applied.label}$capped: $sign$pts pts';
  }
}

class ReliabilityReport {
  final double score;
  final List<ScoredEvent> history;
  final int ridesCounted;
  const ReliabilityReport(this.score, this.history, this.ridesCounted);

  int get percent => (score * 100).round();
}

/// Transparent reliability score: the average outcome value over real rides,
/// starting from a neutral prior of [priorRides] virtual rides at
/// [priorValue] so one bad day does not sink a new user.
class ReliabilityScorer {
  final int priorRides;
  final double priorValue;
  final int emergenciesPerMonth;

  const ReliabilityScorer({
    this.priorRides = 5,
    this.priorValue = 0.8,
    this.emergenciesPerMonth = 1,
  });

  ReliabilityReport score(List<ReliabilityEvent> events) {
    final sorted = [...events]..sort((a, b) => a.at.compareTo(b.at));
    var sum = priorRides * priorValue;
    var n = priorRides;
    var current = priorValue;
    final emergencies = <String, int>{};
    final history = <ScoredEvent>[];

    for (final e in sorted) {
      var applied = e.type;
      if (e.type == ReliabilityEventType.emergency) {
        final key = '${e.at.year}-${e.at.month}';
        final used = emergencies[key] ?? 0;
        if (used >= emergenciesPerMonth) {
          applied = ReliabilityEventType.cancelledLate;
        } else {
          emergencies[key] = used + 1;
        }
      }
      if (applied == ReliabilityEventType.emergency) {
        // Excused: recorded but not averaged in.
        history.add(ScoredEvent(e, applied, current, 0));
        continue;
      }
      sum += applied.value;
      n += 1;
      final next = sum / n;
      history.add(ScoredEvent(e, applied, next, next - current));
      current = next;
    }
    return ReliabilityReport(current, history, n - priorRides);
  }
}

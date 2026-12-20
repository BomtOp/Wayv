import 'dart:async';

/// Runs ride changes one at a time, so two phones (or a phone and a judge)
/// acting on the same ride at the same moment can't both act on stale state.
///
/// Rides change rarely and each change takes milliseconds, so one queue for
/// the whole server is simple and fast enough. The lock is re-entrant: a
/// change that starts another change (a driver cancel confirming the backup
/// ride) runs it straight away instead of waiting on itself.
class RideLock {
  RideLock._();

  static Future<void> _tail = Future.value();
  static final Object _held = Object();

  static Future<T> run<T>(Future<T> Function() action) {
    if (Zone.current[_held] == true) return action();
    final previous = _tail;
    final done = Completer<void>();
    _tail = done.future;
    return previous
        .then((_) {
          return runZoned(action, zoneValues: {_held: true});
        })
        .whenComplete(done.complete);
  }
}

import 'dart:async';

/// Debounces rapid calls to [run] by [delay].
/// Used by the autosave state machine to wait 2 seconds after the last edit
/// before triggering a write to Isar.
class Debouncer {
  Debouncer({required this.delay});

  final Duration delay;
  Timer? _timer;

  /// Schedules [action] to run after [delay].
  /// Any previous pending call is cancelled and the timer resets.
  void run(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// Cancels any pending call without running it.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Cancels any pending call and releases resources.
  void dispose() => cancel();
}

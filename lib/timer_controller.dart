import "dart:async";

import "package:flutter/foundation.dart";

import "models/session.dart";

class TimerController extends ChangeNotifier {
  TimerController({
    this.focusLength = const Duration(minutes: 25),
    this.shortBreakLength = const Duration(minutes: 5),
    this.longBreakLength = const Duration(minutes: 15),
    this.longBreakEvery = 4,
  }) : _remaining = focusLength;

  final Duration focusLength;
  final Duration shortBreakLength;
  final Duration longBreakLength;
  final int longBreakEvery;

  SessionKind _kind = SessionKind.focus;
  Duration _remaining;
  Timer? _ticker;
  DateTime? _deadline;
  DateTime? _startedAt;
  int _focusCompleted = 0;
  final List<SessionRecord> _history = <SessionRecord>[];

  SessionKind get kind => _kind;
  Duration get remaining => _remaining;
  bool get isRunning => _ticker != null;
  List<SessionRecord> get history => List<SessionRecord>.unmodifiable(_history);
  int get focusCompleted => _focusCompleted;
  int get cyclePosition => _focusCompleted % longBreakEvery;

  Duration get total => _lengthFor(_kind);

  double get progress {
    final int span = total.inMilliseconds;
    if (span <= 0) {
      return 0;
    }
    final double value = 1 - _remaining.inMilliseconds / span;
    return value.clamp(0.0, 1.0);
  }

  String get primaryLabel {
    if (isRunning) {
      return "Pause";
    }
    if (_remaining < total) {
      return "Resume";
    }
    return "Start";
  }

  Duration _lengthFor(SessionKind kind) {
    switch (kind) {
      case SessionKind.focus:
        return focusLength;
      case SessionKind.shortBreak:
        return shortBreakLength;
      case SessionKind.longBreak:
        return longBreakLength;
    }
  }

  void start() {
    if (isRunning) {
      return;
    }
    if (_remaining <= Duration.zero) {
      _remaining = total;
    }
    _startedAt ??= DateTime.now();
    _deadline = DateTime.now().add(_remaining);
    _ticker = Timer.periodic(const Duration(milliseconds: 200), (Timer timer) {
      _tick();
    });
    notifyListeners();
  }

  void pause() {
    if (!isRunning) {
      return;
    }
    _stopTicking();
    notifyListeners();
  }

  void reset() {
    _stopTicking();
    _startedAt = null;
    _remaining = total;
    notifyListeners();
  }

  void skip() {
    _stopTicking();
    _advance(completed: false);
    notifyListeners();
  }

  void _tick() {
    final DateTime? deadline = _deadline;
    if (deadline == null) {
      return;
    }
    final Duration left = deadline.difference(DateTime.now());
    if (left <= Duration.zero) {
      _remaining = Duration.zero;
      _stopTicking();
      _advance(completed: true);
      notifyListeners();
    } else {
      _remaining = left;
      notifyListeners();
    }
  }

  void _stopTicking() {
    _ticker?.cancel();
    _ticker = null;
    _deadline = null;
  }

  void _advance({required bool completed}) {
    final SessionKind finished = _kind;
    final Duration length = _lengthFor(finished);
    if (completed) {
      _history.insert(
        0,
        SessionRecord(
          kind: finished,
          startedAt: _startedAt ?? DateTime.now().subtract(length),
          length: length,
        ),
      );
      if (finished == SessionKind.focus) {
        _focusCompleted += 1;
      }
    }
    _startedAt = null;
    if (finished == SessionKind.focus) {
      final bool due =
          _focusCompleted > 0 && _focusCompleted % longBreakEvery == 0;
      _kind = due ? SessionKind.longBreak : SessionKind.shortBreak;
    } else {
      _kind = SessionKind.focus;
    }
    _remaining = total;
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}

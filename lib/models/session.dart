import "package:flutter/material.dart";

enum SessionKind { focus, shortBreak, longBreak }

extension SessionKindInfo on SessionKind {
  String get label {
    switch (this) {
      case SessionKind.focus:
        return "Focus";
      case SessionKind.shortBreak:
        return "Short break";
      case SessionKind.longBreak:
        return "Long break";
    }
  }

  String get subtitle {
    switch (this) {
      case SessionKind.focus:
        return "Deep work, one task at a time";
      case SessionKind.shortBreak:
        return "Stand up, stretch, look away";
      case SessionKind.longBreak:
        return "Step away and reset properly";
    }
  }

  IconData get icon {
    switch (this) {
      case SessionKind.focus:
        return Icons.center_focus_strong_rounded;
      case SessionKind.shortBreak:
        return Icons.local_cafe_rounded;
      case SessionKind.longBreak:
        return Icons.self_improvement_rounded;
    }
  }
}

class SessionRecord {
  const SessionRecord({
    required this.kind,
    required this.startedAt,
    required this.length,
  });

  final SessionKind kind;
  final DateTime startedAt;
  final Duration length;

  String get summary => "${kind.label} - ${length.inMinutes} min";
}

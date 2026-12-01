import "package:flutter/material.dart";

import "models/session.dart";
import "timer_controller.dart";

void main() {
  runApp(const FocusLoopApp());
}

class FocusLoopApp extends StatelessWidget {
  const FocusLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color seed = Color(0xFF7C5CFF);
    return MaterialApp(
      title: "Focus Loop",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0E0E16),
      ),
      home: const TimerScreen(),
    );
  }
}

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  final TimerController _timer = TimerController();

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  Color _accentFor(SessionKind kind) {
    switch (kind) {
      case SessionKind.focus:
        return const Color(0xFF9D8CFF);
      case SessionKind.shortBreak:
        return const Color(0xFF3DDC97);
      case SessionKind.longBreak:
        return const Color(0xFF4CC9F0);
    }
  }

  String _clock(Duration d) {
    final int minutes = d.inMinutes.remainder(60);
    final int seconds = d.inSeconds.remainder(60);
    final String m = minutes.toString().padLeft(2, "0");
    final String s = seconds.toString().padLeft(2, "0");
    return "$m:$s";
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _timer,
      builder: (BuildContext context, Widget? child) {
        final Color accent = _accentFor(_timer.kind);
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _header(context),
                  const Spacer(),
                  _dial(context, accent),
                  const Spacer(),
                  _controls(context, accent),
                  const SizedBox(height: 22),
                  _log(context),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _header(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                "FOCUS LOOP",
                style: theme.textTheme.labelSmall?.copyWith(
                  letterSpacing: 3.2,
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _timer.kind.subtitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        _cyclePips(theme),
      ],
    );
  }

  Widget _cyclePips(ThemeData theme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(_timer.longBreakEvery, (int index) {
        final bool filled = index < _timer.cyclePosition;
        return Container(
          margin: const EdgeInsets.only(left: 6),
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
          ),
        );
      }),
    );
  }

  Widget _dial(BuildContext context, Color accent) {
    final ThemeData theme = Theme.of(context);
    return Center(
      child: SizedBox(
        width: 268,
        height: 268,
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            SizedBox.expand(
              child: CircularProgressIndicator(
                value: _timer.progress,
                strokeWidth: 14,
                strokeCap: StrokeCap.round,
                backgroundColor: Colors.white.withValues(alpha: 0.06),
                valueColor: AlwaysStoppedAnimation<Color>(accent),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(_timer.kind.icon, color: accent, size: 26),
                const SizedBox(height: 10),
                Text(
                  _clock(_timer.remaining),
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.w300,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _timer.kind.label.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: accent,
                    letterSpacing: 1.8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _controls(BuildContext context, Color accent) {
    return Row(
      children: <Widget>[
        IconButton.outlined(
          onPressed: _timer.reset,
          tooltip: "Reset",
          icon: const Icon(Icons.refresh_rounded),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 54,
            child: FilledButton.icon(
              onPressed: _timer.isRunning ? _timer.pause : _timer.start,
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: const Color(0xFF0E0E16),
                shape: const StadiumBorder(),
              ),
              icon: Icon(
                _timer.isRunning
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                _timer.primaryLabel,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        IconButton.outlined(
          onPressed: _timer.skip,
          tooltip: "Skip",
          icon: const Icon(Icons.skip_next_rounded),
        ),
      ],
    );
  }

  Widget _log(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<SessionRecord> history = _timer.history;
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                "SESSION LOG",
                style: theme.textTheme.labelSmall?.copyWith(
                  letterSpacing: 2.4,
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                "${_timer.focusCompleted} done",
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (history.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Nothing logged yet. Finish a session and it lands here.",
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            SizedBox(
              height: 104,
              child: ListView.separated(
                itemCount: history.length > 3 ? 3 : history.length,
                separatorBuilder: (BuildContext context, int index) {
                  return const Divider(height: 1);
                },
                itemBuilder: (BuildContext context, int index) {
                  final SessionRecord record = history[index];
                  return ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(record.kind.icon, size: 18),
                    title: Text(
                      record.summary,
                      style: theme.textTheme.bodyMedium,
                    ),
                    trailing: Text(
                      _clock(
                        Duration(
                          hours: record.startedAt.hour,
                          minutes: record.startedAt.minute,
                        ),
                      ),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

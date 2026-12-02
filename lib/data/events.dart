import '../models/event.dart';
import 'events_adult_a.dart';
import 'events_adult_b.dart';
import 'events_child.dart';
import 'events_late.dart';
import 'events_teen.dart';
import 'events_young.dart';

/// The full event library. Every entry is age-gated and can require a job,
/// partner, child, degree or prison sentence. Outcomes are weighted, so the
/// same choice can land differently from life to life.
final List<GameEvent> kEvents = <GameEvent>[
  ...kChildhoodEvents,
  ...kTeenEvents,
  ...kYoungAdultEvents,
  ...kAdultEventsA,
  ...kAdultEventsB,
  ...kLateEvents,
];

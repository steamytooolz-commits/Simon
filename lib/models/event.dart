/// A single possible resolution of a choice. The engine picks one by weight,
/// applies the stat deltas, then writes the text into the journal.
class Outcome {
  final int weight;
  final String text;
  final int health;
  final int happiness;
  final int smarts;
  final int looks;
  final int money;
  final int fame;
  final int karma;
  final int friends;
  final int love;

  /// Optional scripted consequence understood by the engine.
  final String? special;

  const Outcome({
    this.weight = 1,
    required this.text,
    this.health = 0,
    this.happiness = 0,
    this.smarts = 0,
    this.looks = 0,
    this.money = 0,
    this.fame = 0,
    this.karma = 0,
    this.friends = 0,
    this.love = 0,
    this.special,
  });
}

class EventChoice {
  final String label;
  final List<Outcome> outcomes;

  const EventChoice(this.label, this.outcomes);

  /// Convenience for a single, deterministic result.
  factory EventChoice.sure(
    String label,
    String text, {
    int health = 0,
    int happiness = 0,
    int smarts = 0,
    int looks = 0,
    int money = 0,
    int fame = 0,
    int karma = 0,
    int friends = 0,
    int love = 0,
    String? special,
  }) {
    return EventChoice(label, [
      Outcome(
        text: text,
        health: health,
        happiness: happiness,
        smarts: smarts,
        looks: looks,
        money: money,
        fame: fame,
        karma: karma,
        friends: friends,
        love: love,
        special: special,
      ),
    ]);
  }
}

/// A scripted life moment offered to the player.
class GameEvent {
  final String id;
  final String title;
  final String body;
  final int minAge;
  final int maxAge;
  final String category;
  final bool needsPartner;
  final bool needsJob;
  final bool inPrison;
  final bool needsChild;
  final bool needsDegree;
  final bool once;
  final List<EventChoice> choices;

  const GameEvent({
    required this.id,
    required this.title,
    required this.body,
    required this.choices,
    this.minAge = 0,
    this.maxAge = 200,
    this.category = 'life',
    this.needsPartner = false,
    this.needsJob = false,
    this.inPrison = false,
    this.needsChild = false,
    this.needsDegree = false,
    this.once = false,
  });

  bool isEligible({
    required int age,
    required bool hasPartner,
    required bool hasJob,
    required bool prison,
    required bool hasChild,
    required bool hasDegree,
    required Set<String> seen,
  }) {
    if (age < minAge || age > maxAge) return false;
    if (needsPartner && !hasPartner) return false;
    if (needsJob && !hasJob) return false;
    if (needsChild && !hasChild) return false;
    if (needsDegree && !hasDegree) return false;
    if (inPrison != prison) return false;
    if (once && seen.contains(id)) return false;
    return true;
  }
}

/// Result of a resolved choice, handed back to the UI.
class ChoiceResult {
  final List<String> lines;
  final bool died;
  final bool marriedNow;
  final bool hadChild;
  final bool wentToPrison;

  const ChoiceResult({
    required this.lines,
    this.died = false,
    this.marriedNow = false,
    this.hadChild = false,
    this.wentToPrison = false,
  });
}

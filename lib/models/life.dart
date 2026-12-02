import 'dart:convert';
import 'dart:math' as math;

/// One line in a character's biography.
class JournalEntry {
  final int age;
  final String text;

  /// 'life', 'event', 'money', 'love', 'crime', 'death', 'milestone'
  final String kind;

  const JournalEntry(this.age, this.text, {this.kind = 'life'});

  Map<String, dynamic> toJson() => {'a': age, 't': text, 'k': kind};

  factory JournalEntry.fromJson(Map<String, dynamic> json) => JournalEntry(
        (json['a'] as num?)?.toInt() ?? 0,
        json['t'] as String? ?? '',
        kind: json['k'] as String? ?? 'life',
      );
}

/// Everything about one simulated person.
class Life {
  int? dbId;

  String name;
  String gender;

  /// Age last celebrated, from 0 (birth) upwards.
  int age;
  int birthYear;

  int health;
  int happiness;
  int smarts;
  int looks;

  int money;
  int fame;
  int karma;
  int friends;

  bool alive;
  String causeOfDeath;

  /// Years left behind bars. While > 0 the yearly loop is restricted.
  int prisonYears;
  int crimes;

  String? jobId;
  int jobLevel;
  int yearsInJob;
  bool retired;

  /// Completed university major, if any.
  String? degree;
  String? studyingFor;
  int studyYearsLeft;

  String? partner;
  bool married;
  int love;
  List<String> children;

  List<JournalEntry> journal;

  /// Actions already taken in the current year.
  Set<String> usedActions;

  /// One-shot events this life has already seen.
  Set<String> seenEvents;

  int legacyEarned;

  Life({
    this.dbId,
    required this.name,
    required this.gender,
    this.age = 0,
    required this.birthYear,
    this.health = 90,
    this.happiness = 75,
    this.smarts = 50,
    this.looks = 50,
    this.money = 0,
    this.fame = 0,
    this.karma = 50,
    this.friends = 0,
    this.alive = true,
    this.causeOfDeath = '',
    this.prisonYears = 0,
    this.crimes = 0,
    this.jobId,
    this.jobLevel = 0,
    this.yearsInJob = 0,
    this.retired = false,
    this.degree,
    this.studyingFor,
    this.studyYearsLeft = 0,
    this.partner,
    this.married = false,
    this.love = 0,
    List<String>? children,
    List<JournalEntry>? journal,
    Set<String>? usedActions,
    Set<String>? seenEvents,
    this.legacyEarned = 0,
  })  : children = children ?? <String>[],
        journal = journal ?? <JournalEntry>[],
        usedActions = usedActions ?? <String>{},
        seenEvents = seenEvents ?? <String>{};

  int get year => birthYear + age;

  double get averageStat => (health + happiness + smarts + looks) / 4.0;

  String get genderNoun {
    switch (gender) {
      case 'female':
        return 'woman';
      case 'male':
        return 'man';
      default:
        return 'person';
    }
  }

  String get pronoun {
    switch (gender) {
      case 'female':
        return 'she';
      case 'male':
        return 'he';
      default:
        return 'they';
    }
  }

  String get possessive {
    switch (gender) {
      case 'female':
        return 'her';
      case 'male':
        return 'his';
      default:
        return 'their';
    }
  }

  String get stageLabel {
    if (age < 3) return 'Infant';
    if (age < 6) return 'Toddler';
    if (age < 13) return 'Child';
    if (age < 18) return 'Teenager';
    if (age < 30) return 'Young adult';
    if (age < 50) return 'Adult';
    if (age < 65) return 'Middle-aged';
    if (age < 85) return 'Senior';
    return 'Elder';
  }

  int get netWorth => money;

  void clampStats() {
    health = health.clamp(0, 100).toInt();
    happiness = happiness.clamp(0, 100).toInt();
    smarts = smarts.clamp(0, 100).toInt();
    looks = looks.clamp(0, 100).toInt();
    fame = fame.clamp(0, 100).toInt();
    karma = karma.clamp(0, 100).toInt();
    love = love.clamp(0, 100).toInt();
    friends = friends.clamp(0, 200).toInt();
  }

  void addLog(String text, {String kind = 'life', int? atAge}) {
    journal.insert(0, JournalEntry(atAge ?? age, text, kind: kind));
    if (journal.length > 400) {
      journal.removeRange(300, journal.length);
    }
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'gender': gender,
        'age': age,
        'birthYear': birthYear,
        'health': health,
        'happiness': happiness,
        'smarts': smarts,
        'looks': looks,
        'money': money,
        'fame': fame,
        'karma': karma,
        'friends': friends,
        'alive': alive,
        'cause': causeOfDeath,
        'prison': prisonYears,
        'crimes': crimes,
        'job': jobId,
        'jobLevel': jobLevel,
        'yearsInJob': yearsInJob,
        'retired': retired,
        'degree': degree,
        'studyingFor': studyingFor,
        'studyYearsLeft': studyYearsLeft,
        'partner': partner,
        'married': married,
        'love': love,
        'children': children,
        'journal': journal.map((e) => e.toJson()).toList(),
        'used': usedActions.toList(),
        'seen': seenEvents.toList(),
        'legacy': legacyEarned,
      };

  factory Life.fromJson(Map<String, dynamic> j) {
    return Life(
      name: j['name'] as String? ?? 'Unnamed',
      gender: j['gender'] as String? ?? 'nonbinary',
      age: (j['age'] as num?)?.toInt() ?? 0,
      birthYear: (j['birthYear'] as num?)?.toInt() ?? 2000,
      health: (j['health'] as num?)?.toInt() ?? 90,
      happiness: (j['happiness'] as num?)?.toInt() ?? 75,
      smarts: (j['smarts'] as num?)?.toInt() ?? 50,
      looks: (j['looks'] as num?)?.toInt() ?? 50,
      money: (j['money'] as num?)?.toInt() ?? 0,
      fame: (j['fame'] as num?)?.toInt() ?? 0,
      karma: (j['karma'] as num?)?.toInt() ?? 50,
      friends: (j['friends'] as num?)?.toInt() ?? 0,
      alive: j['alive'] as bool? ?? true,
      causeOfDeath: j['cause'] as String? ?? '',
      prisonYears: (j['prison'] as num?)?.toInt() ?? 0,
      crimes: (j['crimes'] as num?)?.toInt() ?? 0,
      jobId: j['job'] as String?,
      jobLevel: (j['jobLevel'] as num?)?.toInt() ?? 0,
      yearsInJob: (j['yearsInJob'] as num?)?.toInt() ?? 0,
      retired: j['retired'] as bool? ?? false,
      degree: j['degree'] as String?,
      studyingFor: j['studyingFor'] as String?,
      studyYearsLeft: (j['studyYearsLeft'] as num?)?.toInt() ?? 0,
      partner: j['partner'] as String?,
      married: j['married'] as bool? ?? false,
      love: (j['love'] as num?)?.toInt() ?? 0,
      children:
          (j['children'] as List?)?.map((e) => e.toString()).toList() ?? [],
      journal: (j['journal'] as List?)
              ?.map((e) =>
                  JournalEntry.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList() ??
          [],
      usedActions:
          (j['used'] as List?)?.map((e) => e.toString()).toSet() ?? {},
      seenEvents:
          (j['seen'] as List?)?.map((e) => e.toString()).toSet() ?? {},
      legacyEarned: (j['legacy'] as num?)?.toInt() ?? 0,
    );
  }

  String encode() => jsonEncode(toJson());

  static Life decode(String raw) =>
      Life.fromJson(jsonDecode(raw) as Map<String, dynamic>);

  String get moneyLabel => formatMoney(money);

  static String formatMoney(int value) {
    final negative = value < 0;
    final v = value.abs();
    String body;
    if (v >= 1000000000) {
      body = '\$${(v / 1000000000).toStringAsFixed(2)}B';
    } else if (v >= 1000000) {
      body = '\$${(v / 1000000).toStringAsFixed(2)}M';
    } else if (v >= 10000) {
      body = '\$${(v / 1000).toStringAsFixed(1)}k';
    } else {
      body = '\$${_thousands(v)}';
    }
    return negative ? '-$body' : body;
  }

  static String _thousands(int v) {
    final s = v.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  /// Score used for the end-of-life summary and legacy payout.
  int get lifeScore {
    int score = age * 4;
    score += health;
    score += happiness * 2;
    score += (smarts + looks) ~/ 2;
    score += fame * 2;
    score += (money / 10000).clamp(-50, 400).toInt();
    score += children.length * 25;
    score += married ? 60 : 0;
    score += (karma - 50);
    return math.max(0, score);
  }

  int get legacyValue => math.max(1, lifeScore ~/ 40);
}

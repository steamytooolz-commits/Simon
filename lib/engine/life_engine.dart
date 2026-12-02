import 'dart:math' as math;

import '../data/activities.dart';
import '../data/careers.dart';
import '../data/events.dart';
import '../data/names.dart';
import '../models/event.dart';
import '../models/life.dart';

class YearResult {
  final List<String> lines;
  final GameEvent? event;
  final bool died;
  final bool retiredNow;

  const YearResult({
    required this.lines,
    this.event,
    this.died = false,
    this.retiredNow = false,
  });
}

class ActionOutcome {
  final List<String> lines;
  final bool died;

  const ActionOutcome({required this.lines, this.died = false});
}

class LifeEngine {
  final Life life;
  final math.Random _rng;

  GameEvent? pendingEvent;

  LifeEngine(this.life, {math.Random? rng}) : _rng = rng ?? math.Random();

  Career? get career => careerById(life.jobId);

  bool get employed => life.jobId != null && !life.retired;

  bool _chance(num percent) => _rng.nextDouble() * 100 < percent;

  int _between(int min, int max) {
    if (max <= min) return min;
    return min + _rng.nextInt(max - min + 1);
  }

  Outcome _pickOutcome(List<Outcome> outcomes) {
    final total = outcomes.fold<int>(0, (sum, o) => sum + o.weight);
    var target = _rng.nextInt(total == 0 ? 1 : total);
    for (final outcome in outcomes) {
      target -= outcome.weight;
      if (target < 0) return outcome;
    }
    return outcomes.last;
  }

  void _log(List<String> lines, String text, {String kind = 'life'}) {
    life.addLog(text, kind: kind);
    lines.add(text);
  }

  void _applyOutcome(Outcome outcome, List<String> lines) {
    life.health += outcome.health;
    life.happiness += outcome.happiness;
    life.smarts += outcome.smarts;
    life.looks += outcome.looks;
    life.money += outcome.money;
    life.fame += outcome.fame;
    life.karma += outcome.karma;
    life.friends += outcome.friends;
    if (outcome.love != 0) {
      life.love = (life.love + outcome.love).clamp(0, 100).toInt();
    }
    life.clampStats();

    if (outcome.text.isNotEmpty) {
      _log(lines, outcome.text, kind: 'event');
    }
    final special = outcome.special;
    if (special != null) {
      _applySpecial(special, lines);
    }
  }

  void _applySpecial(String special, List<String> lines) {
    if (special == 'marry') {
      life.married = true;
      life.love = math.max(life.love, 70);
      _log(lines, 'You and ${life.partner ?? 'your partner'} are married.',
          kind: 'milestone');
      life.happiness += 5;
    } else if (special == 'child') {
      final babyName =
          randomFirstName(_rng.nextBool() ? 'female' : 'male', _rng);
      life.children = [...life.children, babyName];
      life.money -= 2500;
      _log(lines, 'A child is born: $babyName.', kind: 'milestone');
      life.happiness += 8;
    } else if (special == 'divorce') {
      final half = math.max(0, life.money ~/ 2);
      life.money -= half;
      life.partner = null;
      life.married = false;
      life.love = 0;
      _log(lines, 'The marriage ends. It costs you dearly.', kind: 'love');
      life.happiness -= 12;
    } else if (special == 'parole') {
      life.prisonYears = 0;
      _log(lines, 'You are released on parole.', kind: 'crime');
    } else if (special == 'retire') {
      life.retired = true;
      _log(lines, 'You are retired.', kind: 'milestone');
    } else if (special.startsWith('prison:')) {
      final years = int.tryParse(special.split(':').last) ?? 1;
      life.prisonYears = years;
      life.jobId = null;
      life.retired = false;
      life.crimes += 1;
      _log(lines, 'You are sentenced to $years years in prison.',
          kind: 'crime');
    } else if (special.startsWith('job:')) {
      final id = special.substring(4);
      final job = careerById(id);
      if (job != null) {
        life.jobId = job.id;
        life.jobLevel = 0;
        life.yearsInJob = 0;
        life.retired = false;
        _log(lines, 'You start work as a ${job.rankFor(0)}.'.replaceAll('a Extra', 'an Extra'),
            kind: 'milestone');
      }
    } else if (special == 'death') {
      life.alive = false;
      life.causeOfDeath = 'an unexpected accident';
    }
    life.clampStats();
  }

  YearResult advance() {
    if (!life.alive) {
      return const YearResult(lines: [], died: true);
    }

    final lines = <String>[];
    life.age += 1;
    life.usedActions = <String>{};

    _applyYearlyMoney(lines);
    _applyStudy(lines);
    _applyDrift(lines);
    _applyRelationships(lines);
    _checkMilestones(lines);

    life.clampStats();
    final died = _checkDeath(lines);
    final retiredNow = _checkRetirement(lines);

    GameEvent? event;
    if (!died && pendingEvent == null && _chance(82)) {
      event = _selectEvent();
      pendingEvent = event;
    }

    return YearResult(
      lines: lines,
      event: event,
      died: died || !life.alive,
      retiredNow: retiredNow,
    );
  }

  void _applyYearlyMoney(List<String> lines) {
    if (life.prisonYears > 0) {
      life.prisonYears -= 1;
      if (life.prisonYears <= 0) {
        life.prisonYears = 0;
        _log(lines, 'You serve your time and walk out through the gate.',
            kind: 'crime');
        life.happiness += 5;
      } else {
        _log(lines, 'Another year inside. ${life.prisonYears} to go.',
            kind: 'crime');
        life.happiness -= 3;
        life.health -= 1;
      }
      return;
    }

    final job = career;
    if (job != null && !life.retired) {
      final gross = job.payFor(life.jobLevel);
      final net = (gross * 0.72).round();
      life.money += net;
      _log(
        lines,
        'You worked as a ${job.rankFor(life.jobLevel)} and took home '
        '${Life.formatMoney(net)}.',
        kind: 'money',
      );

      life.yearsInJob += 1;
      if (life.jobLevel < job.ranks.length - 1 && life.yearsInJob % 3 == 0) {
        final chance = 30 + (life.smarts ~/ 4) + (life.happiness ~/ 10);
        if (_chance(chance)) {
          life.jobLevel += 1;
          life.happiness += 5;
          _log(lines, 'Promoted to ${job.rankFor(life.jobLevel)}.',
              kind: 'money');
        }
      }
    }

    final rent = 7000 +
        (life.children.length * 3000) +
        (life.married ? 3000 : 0) +
        (life.age > 18 ? 2000 : 0);
    life.money -= rent;

    if (life.money < 0) {
      life.happiness -= 3;
      _log(lines, 'You ended the year in debt.', kind: 'money');
    }
  }

  void _applyStudy(List<String> lines) {
    if (life.studyingFor == null) return;
    life.studyYearsLeft -= 1;
    if (life.studyYearsLeft <= 0) {
      life.degree = life.studyingFor;
      _log(lines, 'You graduate with a degree in ${life.degree!}.',
          kind: 'milestone');
      life.studyingFor = null;
      life.smarts += 10;
      life.happiness += 10;
    } else {
      life.smarts += 2;
      life.money -= 6000;
      _log(lines,
          'Another year of ${life.studyingFor!}. ${life.studyYearsLeft} to go.');
    }
  }

  void _applyDrift(List<String> lines) {
    if (life.prisonYears > 0) {
      if (life.age > 50) life.health -= 1;
      return;
    }

    if (life.age > 45) life.health -= 1;
    if (life.age > 65) life.health -= 1;
    if (life.happiness > 80) life.health += 1;
    if (life.age < 18 && life.age % 3 == 0) {
      life.smarts += 2;
      life.looks += 1;
    }
    if (life.age > 30 && life.looks > 0 && _chance(20)) {
      life.looks -= 1;
    }
    if (life.fame > 0 && _chance(25)) {
      life.fame -= 1;
    }
    if (life.age >= 18 && life.happiness < 25 && _chance(10)) {
      _log(lines, 'The year was heavy. You kept going anyway.');
      life.health -= 1;
    }
  }

  void _applyRelationships(List<String> lines) {
    if (life.partner != null) {
      if (life.married) {
        life.love = life.happiness > 55
            ? (life.love + 2).clamp(0, 100).toInt()
            : (life.love - 3).clamp(0, 100).toInt();
      } else {
        life.love = (life.love - 2).clamp(0, 100).toInt();
      }

      if (life.love <= 0) {
        _log(lines, '${life.partner} has left. The house is very quiet.',
            kind: 'love');
        life.partner = null;
        life.married = false;
        life.love = 0;
        life.happiness -= 10;
      }
    }

    if (life.children.isNotEmpty && life.age > 20 && _chance(15)) {
      life.happiness += 2;
    }
  }

  void _checkMilestones(List<String> lines) {
    if (life.age == 6) {
      _log(lines, 'You start school.', kind: 'milestone');
    } else if (life.age == 18) {
      _log(lines, 'You finish school and the world opens up.',
          kind: 'milestone');
      life.smarts += 3;
    } else if (life.age == 21) {
      _log(lines, 'You are twenty-one. Nobody tells you what to do.',
          kind: 'milestone');
    } else if (life.age == 30) {
      _log(lines, 'You turn thirty.', kind: 'milestone');
    } else if (life.age == 50) {
      _log(lines, 'Fifty. Half a century of you.', kind: 'milestone');
    }
  }

  bool _checkRetirement(List<String> lines) {
    if (life.age >= 65 && employed) {
      life.retired = true;
      _log(lines, 'You retire at sixty-five.', kind: 'milestone');
      return true;
    }
    return false;
  }

  bool _checkDeath(List<String> lines) {
    if (!life.alive) return true;

    double risk = 0;
    if (life.age >= 60) risk += (life.age - 60) * 0.9;
    if (life.health < 50) risk += (50 - life.health) * 0.7;
    if (life.health < 20) risk += 8;
    if (life.prisonYears > 0) risk += 1.5;

    if (life.health <= 0) {
      _die(lines, 'Your body gave out');
      return true;
    }

    if (risk > 0 && _chance(risk)) {
      _die(lines, _deathCause());
      return true;
    }
    return false;
  }

  String _deathCause() {
    final causes = <String>[
      'a heart attack',
      'a short illness',
      'a stroke',
      'an accident at home',
      'complications from an infection',
      'a fall',
    ];
    if (life.prisonYears > 0) return 'an altercation in prison';
    return causes[_rng.nextInt(causes.length)];
  }

  void _die(List<String> lines, String cause) {
    life.alive = false;
    life.causeOfDeath = cause;
    life.legacyEarned = life.legacyValue;
    _log(lines, 'You died at ${life.age} of $cause.', kind: 'death');
  }

  GameEvent? _selectEvent() {
    final eligible = kEvents.where((event) {
      return event.isEligible(
        age: life.age,
        hasPartner: life.partner != null,
        hasJob: employed,
        prison: life.prisonYears > 0,
        hasChild: life.children.isNotEmpty,
        hasDegree: life.degree != null,
        seen: life.seenEvents,
      );
    }).toList();

    if (eligible.isEmpty) return null;
    return eligible[_rng.nextInt(eligible.length)];
  }

  ChoiceResult choose(int index) {
    final event = pendingEvent;
    if (event == null || index < 0 || index >= event.choices.length) {
      return const ChoiceResult(lines: []);
    }

    final lines = <String>[];
    final choice = event.choices[index];
    final outcome = _pickOutcome(choice.outcomes);

    life.seenEvents = {...life.seenEvents, event.id};
    pendingEvent = null;

    final marriedBefore = life.married;
    final childCountBefore = life.children.length;

    _applyOutcome(outcome, lines);

    if (life.health <= 0 && life.alive) {
      _die(lines, 'the consequences of that decision');
    }

    return ChoiceResult(
      lines: lines,
      died: !life.alive,
      marriedNow: !marriedBefore && life.married,
      hadChild: life.children.length > childCountBefore,
      wentToPrison: life.prisonYears > 0,
    );
  }

  ActionOutcome act(String id) {
    if (life.usedActions.contains(id)) {
      return const ActionOutcome(lines: ['You already did that this year.']);
    }

    final lines = <String>[];
    life.usedActions = {...life.usedActions, id};

    switch (id) {
      case 'study':
        final gain = _between(2, 4) + (life.smarts >= 70 ? 2 : 1);
        life.smarts += gain;
        life.happiness -= 2;
        _log(lines, 'You put the hours in. Smarts +$gain.');
        break;
      case 'gym':
        if (life.money < 60) {
          return const ActionOutcome(lines: ['You cannot afford a day pass.']);
        }
        life.money -= 60;
        life.health += _between(3, 6);
        life.looks += _between(1, 3);
        life.happiness += 2;
        _log(lines, 'You trained hard. You feel stronger.');
        break;
      case 'socialise':
        life.happiness += _between(4, 8);
        life.friends += 1;
        life.money -= _between(20, 90);
        _log(lines, 'A good evening with people you like.');
        break;
      case 'overtime':
        if (!employed) {
          return const ActionOutcome(lines: ['You have no job to work at.']);
        }
        final extra = (career!.payFor(life.jobLevel) * 0.08).round();
        life.money += extra;
        life.health -= 2;
        life.happiness -= 3;
        _log(lines,
            'Overtime. You bank ${Life.formatMoney(extra)} and lose an evening.',
            kind: 'money');
        break;
      case 'meditate':
        life.happiness += _between(3, 6);
        life.health += 2;
        _log(lines, 'You slow down. It helps more than you admit.');
        break;
      case 'doctor':
        if (life.money < 300) {
          return const ActionOutcome(lines: ['You cannot afford the visit.']);
        }
        life.money -= 300;
        final gain = _between(5, 10);
        life.health += gain;
        _log(lines, 'The doctor sorts you out. Health +$gain.');
        break;
      case 'party':
        life.happiness += _between(5, 10);
        life.health -= _between(2, 5);
        life.looks += 1;
        if (_chance(12)) {
          life.money -= _between(100, 500);
          _log(lines, 'A wild night that ends with a lost phone.');
        } else {
          _log(lines, 'You danced until the lights came on.');
        }
        break;
      case 'invest':
        if (life.money < 500) {
          return const ActionOutcome(
              lines: ['You need at least \$500 to invest.']);
        }
        final stake = math.min(life.money, 20000);
        final roll = _rng.nextDouble();
        if (roll < 0.48) {
          final gain = (stake * 0.22).round();
          life.money += gain;
          _log(lines, 'The market was kind. You made ${Life.formatMoney(gain)}.',
              kind: 'money');
        } else if (roll < 0.82) {
          final loss = (stake * 0.25).round();
          life.money -= loss;
          _log(lines, 'A bad quarter. You lost ${Life.formatMoney(loss)}.',
              kind: 'money');
        } else {
          final loss = (stake * 0.55).round();
          life.money -= loss;
          life.happiness -= 4;
          _log(lines,
              'The market fell out from under you. ${Life.formatMoney(loss)} gone.',
              kind: 'money');
        }
        break;
      case 'date':
        final chance = 30 + (life.looks ~/ 3) + (life.happiness ~/ 10);
        if (_chance(chance)) {
          final partnerGender = _rng.nextBool() ? 'female' : 'male';
          life.partner = randomFullName(partnerGender, _rng);
          life.love = _between(35, 60);
          life.happiness += 8;
          _log(lines, 'You meet ${life.partner}. It goes well.', kind: 'love');
        } else {
          life.happiness -= 2;
          _log(lines, 'An awkward evening. You leave early.', kind: 'love');
        }
        break;
      case 'propose':
        if (life.partner == null) {
          return const ActionOutcome(lines: ['There is nobody to ask.']);
        }
        if (life.love < 45) {
          life.happiness -= 6;
          _log(lines, 'They say no. It is a quiet drive home.', kind: 'love');
        } else {
          life.married = true;
          life.money -= 4000;
          life.love = 100;
          life.happiness += 12;
          life.addLog('You married ${life.partner}.', kind: 'milestone');
          lines.add('You married ${life.partner}.');
        }
        break;
      case 'child':
        if (!life.married) {
          return const ActionOutcome(lines: ['You are not married.']);
        }
        if (life.age > 50) {
          return const ActionOutcome(lines: ['It is too late for that now.']);
        }
        final childName =
            randomFirstName(_rng.nextBool() ? 'female' : 'male', _rng);
        life.children = [...life.children, childName];
        life.money -= 2500;
        life.happiness += 10;
        _log(lines, 'A child is born: $childName.', kind: 'milestone');
        break;
      case 'read':
        life.smarts += _between(3, 6);
        life.happiness += 2;
        _log(lines, 'You read until the lights go out.');
        break;
      case 'weights':
        life.health += _between(2, 5);
        life.looks += 1;
        _log(lines, 'You get stronger. The yard notices.');
        break;
      default:
        return const ActionOutcome(lines: ['Nothing happens.']);
    }

    life.clampStats();
    return ActionOutcome(lines: lines, died: !life.alive);
  }

  ActionOutcome applyForJob(Career job) {
    if (life.age < job.minAge) {
      return const ActionOutcome(lines: ['You are too young for that job.']);
    }
    if (job.needsDegree && life.degree == null) {
      return ActionOutcome(
          lines: ['${job.title} requires a university degree.']);
    }
    final lines = <String>[];
    final delta = life.smarts - job.smarts;
    final chance = (52 + delta * 1.4 + life.looks * 0.25).clamp(8, 95);
    if (_chance(chance)) {
      life.jobId = job.id;
      life.jobLevel = 0;
      life.yearsInJob = 0;
      life.retired = false;
      life.happiness += 6;
      _log(lines, 'You are hired as a ${job.rankFor(0)} at ${job.field}.',
          kind: 'milestone');
    } else {
      life.happiness -= 3;
      _log(lines, 'They went with someone else. The rejection email is very '
          'polite.');
    }
    return ActionOutcome(lines: lines);
  }

  ActionOutcome quitJob() {
    if (life.jobId == null) {
      return const ActionOutcome(lines: ['You have no job.']);
    }
    final lines = <String>[];
    life.jobId = null;
    life.jobLevel = 0;
    life.yearsInJob = 0;
    life.happiness -= 2;
    _log(lines, 'You quit. The relief is immediate and terrifying.');
    return ActionOutcome(lines: lines);
  }

  ActionOutcome retire() {
    if (life.age < 55) {
      return const ActionOutcome(lines: ['You are too young to retire.']);
    }
    if (life.retired) {
      return const ActionOutcome(lines: ['You are already retired.']);
    }
    final lines = <String>[];
    life.retired = true;
    _log(lines, 'You retire from work.', kind: 'milestone');
    return ActionOutcome(lines: lines);
  }

  ActionOutcome enroll(String major) {
    if (life.age < 18) {
      return const ActionOutcome(lines: ['Finish school first.']);
    }
    if (life.degree != null || life.studyingFor != null) {
      return const ActionOutcome(lines: ['You are already studying.']);
    }
    if (life.money < kDegreeCost) {
      return ActionOutcome(lines: [
        'Tuition is ${Life.formatMoney(kDegreeCost)}. You cannot afford it.'
      ]);
    }
    final lines = <String>[];
    life.money -= kDegreeCost;
    life.studyingFor = major;
    life.studyYearsLeft = kDegreeYears;
    _log(lines, 'You enrol in $major. Four years, starting now.',
        kind: 'milestone');
    return ActionOutcome(lines: lines);
  }

  ActionOutcome commitCrime(Crime crime) {
    if (life.age < crime.minAge) {
      return const ActionOutcome(lines: ['You are too young.']);
    }
    if (life.prisonYears > 0) {
      return const ActionOutcome(lines: ['You are in no position to.']);
    }
    if (life.usedActions.contains('crime_${crime.id}')) {
      return const ActionOutcome(lines: ['Too soon to try that again.']);
    }
    life.usedActions = {...life.usedActions, 'crime_${crime.id}'};

    final lines = <String>[];
    final chance = (crime.risk - (life.smarts ~/ 6)).clamp(8, 92);

    if (!_chance(chance)) {
      final reward = _between(crime.minReward, crime.maxReward);
      life.money += reward;
      life.karma -= 3;
      life.crimes += 1;
      _log(lines, 'It works. You walk away with ${Life.formatMoney(reward)}.',
          kind: 'crime');
    } else {
      life.karma -= 5;
      if (_chance(60)) {
        life.prisonYears = crime.jailYears;
        life.jobId = null;
        life.retired = false;
        life.crimes += 1;
        _log(lines, 'You are caught and sentenced to ${crime.jailYears} years.',
            kind: 'crime');
      } else {
        final fine = _between(200, 2500);
        life.money -= fine;
        _log(lines,
            'Caught, fined ${Life.formatMoney(fine)} and let go with a warning.',
            kind: 'crime');
      }
    }
    life.clampStats();
    return ActionOutcome(lines: lines);
  }
}

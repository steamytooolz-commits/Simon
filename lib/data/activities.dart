import '../models/life.dart';

/// A repeatable yearly action shown in the Actions sheet.
class Activity {
  final String id;
  final String title;
  final String description;
  final int minAge;
  final int maxAge;
  final bool needsJob;
  final bool needsPartner;
  final bool needsMarriage;
  final bool prisonOnly;

  const Activity({
    required this.id,
    required this.title,
    required this.description,
    this.minAge = 0,
    this.maxAge = 200,
    this.needsJob = false,
    this.needsPartner = false,
    this.needsMarriage = false,
    this.prisonOnly = false,
  });

  bool availableFor(Life life) {
    if (life.age < minAge || life.age > maxAge) return false;
    if (needsJob && life.jobId == null) return false;
    if (needsPartner && life.partner == null) return false;
    if (needsMarriage && !life.married) return false;
    if (prisonOnly != (life.prisonYears > 0)) return false;
    return true;
  }
}

const List<Activity> kActivities = [
  Activity(id: 'study', title: 'Study hard', description: 'Textbooks, flashcards, and a quiet evening. +Smarts', minAge: 5),
  Activity(id: 'gym', title: 'Train at the gym', description: 'Lift, run, repeat. +Health, +Looks, -cash', minAge: 14),
  Activity(id: 'socialise', title: 'See your friends', description: 'Dinner, gossip, and a late walk home. +Happiness', minAge: 12),
  Activity(id: 'overtime', title: 'Work overtime', description: 'Extra hours, extra pay, less sleep.', minAge: 16, needsJob: true),
  Activity(id: 'meditate', title: 'Slow down', description: 'Walk, breathe, journal. +Happiness, +Health', minAge: 12),
  Activity(id: 'doctor', title: 'See a doctor', description: 'A check-up and a prescription. -cash, +Health', minAge: 16),
  Activity(id: 'party', title: 'Go out', description: 'Loud music, bad decisions. +Happiness, risk', minAge: 17),
  Activity(id: 'invest', title: 'Invest your savings', description: 'Put money into the market. Risky.', minAge: 18),
  Activity(id: 'date', title: 'Go on a date', description: 'Meet someone new. Needs a little courage.', minAge: 16),
  Activity(id: 'propose', title: 'Propose', description: 'Ask your partner to marry you.', minAge: 20, needsPartner: true),
  Activity(id: 'child', title: 'Start a family', description: 'Try for a child with your spouse.', minAge: 20, needsMarriage: true),
  Activity(id: 'read', title: 'Read in the library', description: 'Prison has few privileges. Books are one.', minAge: 18, prisonOnly: true),
  Activity(id: 'weights', title: 'Use the yard weights', description: 'Stay strong. Stay visible. Stay safe.', minAge: 18, prisonOnly: true),
];

class Crime {
  final String id;
  final String title;
  final String description;
  final int minAge;
  final int minReward;
  final int maxReward;
  final int risk;
  final int jailYears;

  const Crime({
    required this.id,
    required this.title,
    required this.description,
    required this.minAge,
    required this.minReward,
    required this.maxReward,
    required this.risk,
    required this.jailYears,
  });
}

const List<Crime> kCrimes = [
  Crime(id: 'shoplift', title: 'Shoplift', description: 'Small items, quick hands.', minAge: 12, minReward: 40, maxReward: 220, risk: 22, jailYears: 1),
  Crime(id: 'pickpocket', title: 'Pickpocket', description: 'A busy crowd and an unattended coat.', minAge: 14, minReward: 80, maxReward: 400, risk: 30, jailYears: 1),
  Crime(id: 'scam', title: 'Run a phone scam', description: 'Convince strangers to part with their savings.', minAge: 16, minReward: 300, maxReward: 1800, risk: 35, jailYears: 2),
  Crime(id: 'burglary', title: 'Burgle a house', description: 'A nice house, a loose window, a long night.', minAge: 16, minReward: 600, maxReward: 4000, risk: 42, jailYears: 3),
  Crime(id: 'cartheft', title: 'Steal a car', description: 'Hotwire it and drive it to a chop shop.', minAge: 16, minReward: 1200, maxReward: 7000, risk: 48, jailYears: 3),
  Crime(id: 'embezzle', title: 'Embezzle from work', description: 'Move money slowly and hope nobody audits.', minAge: 22, minReward: 4000, maxReward: 30000, risk: 50, jailYears: 5),
  Crime(id: 'heist', title: 'Plan a heist', description: 'Six months of planning, one very bad morning.', minAge: 21, minReward: 20000, maxReward: 180000, risk: 65, jailYears: 8),
];

Crime? crimeById(String id) {
  for (final c in kCrimes) {
    if (c.id == id) return c;
  }
  return null;
}

/// Legacy perks bought with points earned from previous lives.
class Perk {
  final String id;
  final String title;
  final String description;
  final int cost;
  final int health;
  final int happiness;
  final int smarts;
  final int looks;
  final int money;

  const Perk({
    required this.id,
    required this.title,
    required this.description,
    required this.cost,
    this.health = 0,
    this.happiness = 0,
    this.smarts = 0,
    this.looks = 0,
    this.money = 0,
  });
}

const List<Perk> kPerks = [
  Perk(id: 'healthy', title: 'Good genes', description: 'Start every life with a stronger body.', cost: 3, health: 12),
  Perk(id: 'smart', title: 'Curious child', description: 'Books, questions, and a head start at school.', cost: 3, smarts: 10),
  Perk(id: 'looks', title: 'Early bloomer', description: 'A face that opens doors before you can talk.', cost: 2, looks: 10),
  Perk(id: 'happy', title: 'Warm start', description: 'A childhood that makes the hard years easier.', cost: 2, happiness: 10),
  Perk(id: 'trust', title: 'Family money', description: 'A trust fund waiting at eighteen.', cost: 4, money: 25000),
];

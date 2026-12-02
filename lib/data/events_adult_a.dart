import '../models/event.dart';

/// Adult life, part one.
final List<GameEvent> kAdultEventsA = <GameEvent>[
  GameEvent(
    id: 'promotion',
    title: 'The promotion',
    body: 'Your manager pulls you aside: there is a senior role open, and your '
        'name came up. It is longer hours and considerably more money.',
    minAge: 24,
    maxAge: 55,
    category: 'work',
    needsJob: true,
    choices: [
      EventChoice('Take it', [
        Outcome(weight: 3, text: 'You get the title and the pay bump. The first '
            'month is chaos; the second is competence.', money: 6000,
            happiness: 5, health: -3),
        Outcome(text: 'The role goes to someone external. You spend a year '
            'training them, unpaid.', happiness: -6, smarts: 2),
      ]),
      EventChoice.sure('Negotiate for the money without the title', 'You get a '
          '20% raise and keep your evenings. Your colleagues cannot believe it '
          'worked.', money: 9000, happiness: 6, smarts: 3),
      EventChoice.sure('Say no, ask for a clearer path later', 'Your manager is '
          'surprised, then impressed. Six months later a better role lands.',
          smarts: 4, happiness: 2),
    ],
  ),
  GameEvent(
    id: 'office_politics',
    title: 'The credit',
    body: 'Your idea presented in the meeting. Your boss presented it as theirs. '
        'The executive team loved it.',
    minAge: 24,
    maxAge: 55,
    category: 'work',
    needsJob: true,
    choices: [
      EventChoice('Call it out in the meeting', [
        Outcome(weight: 2, text: 'You correct the record calmly and with '
            'receipts. Two executives look at your boss differently afterwards.',
            fame: 3, money: 2500, happiness: 4, karma: 2),
        Outcome(text: 'It gets awkward. The room goes cold. Your boss does not '
            'forget it and neither do you.', happiness: -5, money: -1000),
      ]),
      EventChoice.sure('Email your boss with a paper trail', 'You stay '
          'professional and quietly copy the project lead. Three months later '
          'you get the credit and the raise.', karma: 3, money: 3000, smarts: 4),
      EventChoice.sure('Let it go', 'You let them have it. Resentment settles in '
          'like weather.', happiness: -4),
    ],
  ),
  GameEvent(
    id: 'layoff',
    title: 'Restructuring',
    body: 'A calendar invite titled "quick chat" lands at 9am. HR is in the '
        'room. Your badge stops working before you reach the lift.',
    minAge: 23,
    maxAge: 62,
    category: 'work',
    needsJob: true,
    choices: [
      EventChoice.sure('Take the package and retrain', 'You use the severance '
          'to study part-time. Three months later you are better qualified than '
          'before.', money: 8000, smarts: 8, happiness: -2),
      EventChoice.sure('Apply everywhere immediately', 'You send ninety '
          'applications in two weeks and land something within the month.',
          money: 2000, happiness: -3, smarts: 3),
      EventChoice.sure('Spiral', 'You take a year off, mostly asleep, and burn '
          'through your savings. Something has to change.', money: -9000,
          health: -6, happiness: -6),
    ],
  ),
  GameEvent(
    id: 'proposal',
    title: 'The question',
    body: 'You and your partner have been together long enough that people have '
        'started asking. Tonight, over dinner, the conversation goes quiet in a '
        'way that feels deliberate.',
    minAge: 22,
    maxAge: 60,
    category: 'love',
    needsPartner: true,
    once: true,
    choices: [
      EventChoice('Propose', [
        Outcome(weight: 3, text: 'They say yes before you finish the sentence. '
            'You cry in a restaurant and nobody minds.', happiness: 18,
            money: -3000, special: 'marry'),
        Outcome(text: 'They say they need time. The silence on the drive home is '
            'the longest of your life, but they say yes a week later.',
            happiness: 10, money: -3000, special: 'marry'),
      ]),
      EventChoice.sure('Talk about the future instead', 'You have the best '
          'conversation of your relationship and no rings are involved. '
          'Affection deepens.', happiness: 6),
      EventChoice.sure('Change the subject', 'The moment passes. You both notice '
          'that it passed.', happiness: -4, love: -8),
    ],
  ),
  GameEvent(
    id: 'affair',
    title: 'Someone else',
    body: 'A colleague lingers by your desk after everyone has left. The '
        'conversation is too easy, and you both know why.',
    minAge: 25,
    maxAge: 60,
    category: 'love',
    needsPartner: true,
    once: true,
    choices: [
      EventChoice('Go there', [
        Outcome(text: 'It lasts four months. Your partner finds out from a '
            'mismatched receipt and the ending is as ugly as it is deserved.',
            happiness: -10, love: -40, karma: -12),
        Outcome(weight: 2, text: 'You stop it before it becomes anything, and '
            'feel the near-miss for a long time.', happiness: -3, karma: 3),
      ]),
      EventChoice.sure('Go home and talk to your partner', 'You tell them about '
          'the crush and the loneliness underneath it. The honesty brings you '
          'closer.', love: 15, happiness: 8, karma: 4),
      EventChoice.sure('Keep your distance', 'You keep it friendly and '
          'professional. Nothing happens, which is exactly the point.',
          karma: 3, happiness: 1),
    ],
  ),
  GameEvent(
    id: 'mortgage',
    title: 'The house',
    body: 'A small house with a garden is on the market. The mortgage would be '
        'most of your income for twenty-five years.',
    minAge: 25,
    maxAge: 55,
    category: 'money',
    once: true,
    choices: [
      EventChoice.sure('Buy it', 'You sign forty pages and get the keys. The '
          'first night you sit on the floor and eat takeaway, happier than you '
          'expected.', money: -40000, happiness: 14, smarts: 2),
      EventChoice.sure('Keep renting and invest the difference', 'You put the '
          'deposit into an index fund and sleep soundly. Your landlord sells '
          'the building; you move again.', money: 12000, happiness: 3),
    ],
  ),
];

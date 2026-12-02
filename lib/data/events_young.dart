import '../models/event.dart';

/// Early adulthood, ages 18-24.
final List<GameEvent> kYoungAdultEvents = <GameEvent>[
  GameEvent(
    id: 'dorm_party',
    title: 'First week of freedom',
    body: 'You are eighteen, living away from home for the first time, and the '
        'floor above you is throwing a party that sounds like a riot.',
    minAge: 18,
    maxAge: 20,
    category: 'adult',
    choices: [
      EventChoice.sure('Go up and join in', 'You meet nine people whose names '
          'you will forget, and one you will not. Welcome to adulthood.',
          happiness: 8, health: -2, looks: 1),
      EventChoice.sure('Stay in and unpack', 'You label your boxes and get a '
          'full night of sleep. Tomorrow you will be the only one who can find '
          'their toothbrush.', smarts: 3, health: 2),
    ],
  ),
  GameEvent(
    id: 'internship',
    title: 'The unpaid internship',
    body: 'A company you admire offers you an internship. It pays nothing, '
        'requires a two-hour commute, and could open every door you want.',
    minAge: 19,
    maxAge: 26,
    category: 'work',
    once: true,
    choices: [
      EventChoice.sure('Take it', 'You make coffee, then spreadsheets, then '
          'friends. Your supervisor writes you a reference that changes your '
          'career.', smarts: 6, money: -1200, happiness: 3, fame: 2),
      EventChoice.sure('Ask for a stipend or walk', 'They find a small budget '
          'for travel and lunch. You take the job with your dignity intact.',
          smarts: 4, money: 400, happiness: 4),
    ],
  ),
  GameEvent(
    id: 'first_apartment',
    title: 'Your own place',
    body: 'A tiny studio with a window that faces a wall. The rent is 40% of '
        'your take-home pay and it is, undeniably, yours.',
    minAge: 19,
    maxAge: 30,
    category: 'money',
    once: true,
    choices: [
      EventChoice.sure('Sign the lease', 'You sleep on a mattress on the floor '
          'for a month and feel like a king. Rent becomes a monthly fact of '
          'life.', happiness: 7, money: -1500, smarts: 2),
      EventChoice.sure('Stay with your parents and save', 'You bank the rent '
          'difference. It is not glamorous, and your savings account grows.',
          money: 6000, happiness: -2),
    ],
  ),
  GameEvent(
    id: 'bad_roommate',
    title: 'The roommate problem',
    body: 'Your roommate has not paid rent in two months, has started a band in '
        'the living room, and ate your clearly labelled leftovers.',
    minAge: 19,
    maxAge: 32,
    category: 'money',
    choices: [
      EventChoice('Confront them', [
        Outcome(weight: 2, text: 'They pay up and apologise. The band even gets '
            'better. You establish a boundary and it holds.', happiness: 5,
            money: 900, karma: 3),
        Outcome(text: 'The confrontation turns into a shouting match. You move '
            'out and lose the deposit.', money: -1400, happiness: -5),
      ]),
      EventChoice.sure('Cover it and say nothing', 'You pay their share for a '
          'year. Resentment quietly becomes a permanent house guest.',
          money: -2400, happiness: -6),
    ],
  ),
  GameEvent(
    id: 'crypto_tip',
    title: 'A sure thing',
    body: 'A friend from college has a tip: put everything into a coin with a '
        'dog on it. He has already doubled his money.',
    minAge: 20,
    maxAge: 45,
    category: 'money',
    once: true,
    choices: [
      EventChoice('Go all in', [
        Outcome(weight: 2, text: 'The coin triples in six weeks and then drops '
            '99%. You sell at the top by pure luck and never speak of it again.',
            money: 12000, happiness: 6, karma: -1),
        Outcome(weight: 3, text: 'The coin goes to zero in eleven days. You '
            'watch the chart in silence.', money: -3000, happiness: -8),
      ]),
      EventChoice.sure('Put in a small amount for fun', 'You lose it, learn a '
          'cheap lesson, and keep the friendship.', money: -200, smarts: 4),
      EventChoice.sure('Decline', 'The coin collapses two months later. You '
          'feel briefly, enormously wise.', smarts: 2, happiness: 2),
    ],
  ),
  GameEvent(
    id: 'credit_card',
    title: 'Pre-approved',
    body: 'A credit card arrives in the post, pre-approved, with a limit that '
        'feels like a lot of money and is not.',
    minAge: 20,
    maxAge: 30,
    category: 'money',
    once: true,
    choices: [
      EventChoice('Max it out on things you want', [
        Outcome(weight: 2, text: 'For one glorious month you own things. Then '
            'the statement arrives and the interest starts compounding.',
            money: -2000, happiness: 4, smarts: -2),
        Outcome(text: 'You pay it off just in time and cut the card up. Your '
            'credit score survives.', money: -300, smarts: 4),
      ]),
      EventChoice.sure('Use it only for groceries and pay in full', 'You build '
          'a credit score and a mildly smug relationship with personal finance.',
          smarts: 4, happiness: 1),
      EventChoice.sure('Cut it up on arrival', 'You keep spending cash only. '
          'Boring, effective, and very hard to get into debt.', smarts: 3,
          money: 200),
    ],
  ),
  GameEvent(
    id: 'travel_offer',
    title: 'Cheap flights to Lisbon',
    body: 'A fare alert pings your phone: \$180 return to Lisbon, leaving '
        'Friday. You have work. You have, technically, the money.',
    minAge: 21,
    maxAge: 40,
    category: 'life',
    once: true,
    choices: [
      EventChoice.sure('Book it and go', 'You walk the hills of Alfama at 2am, '
          'eat pasteis for breakfast, and come home someone slightly different.',
          money: -900, happiness: 12, looks: 2, smarts: 2),
      EventChoice.sure('Book it but work remotely from there', 'You answer '
          'emails at golden hour and discover a city that fixes your posture.',
          money: -1100, happiness: 9, smarts: 3),
      EventChoice.sure('Close the tab', 'You save the money and keep your '
          'routine. The alert stops arriving eventually.', happiness: -1),
    ],
  ),
  GameEvent(
    id: 'late_night',
    title: 'The deadline',
    body: 'It is 11pm and the deliverable is due at 9am. Your manager has '
        'already gone home. Nobody would know if you stopped.',
    minAge: 21,
    maxAge: 55,
    category: 'work',
    needsJob: true,
    choices: [
      EventChoice('Work until it is perfect', [
        Outcome(weight: 2, text: 'You finish at 4am. The client signs. Your boss '
            'notices the shine and says nothing for eight months.', money: 1500,
            smarts: 3, health: -5, happiness: -3),
        Outcome(text: 'You make a typo in the executive summary. It is printed '
            'in hard copy for forty people.', money: -500, happiness: -5),
      ]),
      EventChoice.sure('Do the sensible 80% and go to bed', 'It is good enough, '
          'you are rested, and life continues. There is a lesson in this.',
          health: 3, happiness: 3, smarts: 2),
    ],
  ),
  GameEvent(
    id: 'burnout',
    title: 'Running on empty',
    body: 'You have not had a day off in eleven weeks. Your hands shake when '
        'you pour coffee. This morning you cried in the office bathroom.',
    minAge: 24,
    maxAge: 55,
    category: 'health',
    needsJob: true,
    choices: [
      EventChoice.sure('Take leave and get help', 'You tell your manager the '
          'truth. You take three months off and see a therapist. The world '
          'does not end, and you slowly return.', health: 12, happiness: 10,
          money: -3000),
      EventChoice('Push through it', [
        Outcome(weight: 2, text: 'You faint at your desk. The doctor orders you '
            'to stop for a month.', health: -14, happiness: -8),
        Outcome(text: 'You finish the project and get a bonus. Something in your '
            'chest stays tight for years.', money: 4000, health: -8,
            happiness: -5),
      ]),
      EventChoice.sure('Quit on the spot', 'You walk out, block the number, and '
          'sleep for sixteen hours. You have no plan and no regrets.',
          money: -2000, health: 6, happiness: 8),
    ],
  ),
];

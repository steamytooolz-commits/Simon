import '../models/event.dart';

/// Adult life, part two.
final List<GameEvent> kAdultEventsB = <GameEvent>[
  GameEvent(
    id: 'health_scare',
    title: 'The scan',
    body: 'A routine check turns into a second scan, then a specialist '
        'appointment. The waiting room has very old magazines and nobody talks.',
    minAge: 35,
    maxAge: 70,
    category: 'health',
    choices: [
      EventChoice.sure('Take it seriously and change everything', 'The results '
          'come back benign, but the scare rewires you. You quit drinking, walk '
          'daily, and sleep.', health: 12, happiness: 4, money: -2000),
      EventChoice('Ignore it until the symptoms force you', [
        Outcome(weight: 2, text: 'The symptoms get worse and the eventual '
            'treatment is long and expensive.', health: -12, money: -6000,
            happiness: -6),
        Outcome(text: 'Nothing comes of it. You carry a low-grade dread for a '
            'year and change nothing.', health: -2, happiness: -3),
      ]),
      EventChoice.sure('Get a second opinion', 'The second doctor catches '
          'something the first missed. Early treatment means a full recovery.',
          health: 8, money: -3500, smarts: 3),
    ],
  ),
  GameEvent(
    id: 'midlife',
    title: 'The sports car',
    body: 'You are forty-five, the mirror is doing something new, and there is '
        'a very shiny car in a very shiny showroom.',
    minAge: 40,
    maxAge: 55,
    category: 'life',
    once: true,
    choices: [
      EventChoice.sure('Buy it', 'You drive it home with the windows down. It '
          'is ridiculous. You love it. The insurance is staggering.',
          money: -38000, happiness: 10, looks: 3),
      EventChoice.sure('Take up running instead', 'You sign up for a half '
          'marathon. Six months later you finish, weeping, in the rain.',
          health: 12, happiness: 8, looks: 2),
      EventChoice.sure('Invest the money quietly', 'You put it into an index '
          'fund and tell nobody. The car stays in the showroom.',
          happiness: 1, smarts: 3),
    ],
  ),
  GameEvent(
    id: 'inheritance',
    title: 'The letter from a solicitor',
    body: 'A distant relative you met twice has died and left you something, '
        'conditional on you attending the reading of the will.',
    minAge: 30,
    maxAge: 65,
    category: 'money',
    once: true,
    choices: [
      EventChoice.sure('Attend the reading', 'You inherit a modest sum and a '
          'box of photographs that explain your family better than anyone ever '
          'had.', money: 18000, happiness: 6, smarts: 2),
      EventChoice.sure('Skip it', 'The estate goes to a cousin you have never '
          'heard of. You wonder for years.', happiness: -3),
    ],
  ),
  GameEvent(
    id: 'parents_ill',
    title: 'A phone call at 3am',
    body: 'Your mother is in hospital. It is serious, and it is sudden, and you '
        'are the only one close enough to get there tonight.',
    minAge: 28,
    maxAge: 62,
    category: 'life',
    once: true,
    choices: [
      EventChoice.sure('Drop everything and go', 'You spend three weeks '
          'sleeping in a hospital chair. She recovers slowly. You are glad you '
          'went and exhausted for months.', health: -6, happiness: -4,
          karma: 10, money: -4000),
      EventChoice.sure('Organise the best care you can afford', 'You pay for a '
          'private nurse and visit every weekend. It is the right thing and it '
          'costs a great deal.', money: -14000, karma: 6, happiness: -3),
      EventChoice.sure('Send money and stay at work', 'You send what you can and '
          'stay at your desk. It is easier and it sits with you forever.',
          money: -3000, karma: -6, happiness: -6),
    ],
  ),
  GameEvent(
    id: 'startup',
    title: 'The pitch',
    body: 'Two friends want you to leave your job and found a company with them. '
        'They have a prototype, no revenue, and total conviction.',
    minAge: 24,
    maxAge: 50,
    category: 'work',
    once: true,
    choices: [
      EventChoice('Quit and go all in', [
        Outcome(weight: 2, text: 'You build something people want. Eighteen '
            'months later an acquisition offer arrives that changes your '
            'family future.', money: 250000, fame: 10, happiness: 14,
            health: -6, smarts: 6),
        Outcome(weight: 3, text: 'You burn two years and your savings. The '
            'company folds on a Tuesday. You learn more than any degree taught '
            'you.', money: -30000, happiness: -8, smarts: 8, health: -5),
      ]),
      EventChoice.sure('Join as an advisor, keep your salary', 'You do evenings '
          'and weekends for equity. It is slower and survivable.', money: 5000,
          smarts: 4, happiness: 2),
      EventChoice.sure('Politely decline', 'You stay where you are. The company '
          'eventually sells for a small fortune, and you are genuinely happy '
          'for them.', happiness: 1, smarts: 1),
    ],
  ),
  GameEvent(
    id: 'lawsuit',
    title: 'A letter from a lawyer',
    body: 'You are being sued. The claim is thin, but the legal fees are not, '
        'and it will be public record either way.',
    minAge: 25,
    maxAge: 65,
    category: 'money',
    once: true,
    choices: [
      EventChoice('Fight it in court', [
        Outcome(weight: 2, text: 'The case collapses in the first hearing. You '
            'recover costs and a reputation for being immovable.', money: -4000,
            happiness: 4, fame: 2),
        Outcome(text: 'You lose on a technicality and pay damages plus fees.',
            money: -22000, happiness: -10),
      ]),
      EventChoice.sure('Settle quietly', 'You pay to make it disappear. It costs '
          'money and buys peace.', money: -12000, happiness: -2),
      EventChoice.sure('Ignore the letter', 'A default judgment is entered '
          'against you. It follows you for years.', money: -18000,
          happiness: -8, karma: -4),
    ],
  ),
  GameEvent(
    id: 'charity',
    title: 'The fundraiser',
    body: 'A local school is raising money for a library. They are \$20,000 '
        'short and the deadline is Friday.',
    minAge: 28,
    maxAge: 75,
    category: 'life',
    choices: [
      EventChoice.sure('Write a large cheque', 'Your name goes on a plaque by '
          'the door. Children you will never meet read books because of it.',
          money: -20000, karma: 15, happiness: 10, fame: 4),
      EventChoice.sure('Donate a little and volunteer', 'You spend Saturdays '
          'sorting books and end up on the committee. It becomes a big part of '
          'your life.', money: -500, karma: 8, happiness: 7),
      EventChoice.sure('Say you cannot afford it', 'You decline. Nobody blames '
          'you, and you feel a small, private shame.', karma: -2,
          happiness: -2),
    ],
  ),
  GameEvent(
    id: 'viral',
    title: 'The video',
    body: 'A clip you posted as a joke has 4 million views. Brands are in your '
        'DMs. Your phone will not stop buzzing.',
    minAge: 16,
    maxAge: 60,
    category: 'media',
    once: true,
    choices: [
      EventChoice('Lean all the way in', [
        Outcome(weight: 2, text: 'You ride the wave, sign with a manager, and '
            'become genuinely famous for a while.', fame: 25, money: 30000,
            happiness: 6, health: -4),
        Outcome(text: 'The internet turns on you within a week. The comments '
            'get very dark and you read all of them.', fame: 10,
            happiness: -12, health: -5),
      ]),
      EventChoice.sure('Delete it and go private', 'You delete everything and '
          'turn your account private. The silence is a relief.', fame: 2,
          happiness: 3),
    ],
  ),
  GameEvent(
    id: 'book_deal',
    title: 'A publisher calls',
    body: 'You have been writing on the side for years. A small publisher wants '
        'to turn it into a book, with a tiny advance and total editorial '
        'control for them.',
    minAge: 22,
    maxAge: 75,
    category: 'media',
    once: true,
    choices: [
      EventChoice.sure('Sign the deal', 'The book comes out to modest reviews '
          'and a small, devoted readership. Seeing your name on a spine is '
          'better than you expected.', money: 6000, fame: 6, happiness: 10,
          smarts: 3),
      EventChoice.sure('Self-publish and keep control', 'You sell 12,000 copies '
          'on your own. The money is better and the work is entirely yours.',
          money: 9000, fame: 4, happiness: 7, smarts: 4),
      EventChoice.sure('Decline and keep writing for yourself', 'You keep the '
          'manuscript in a drawer and the joy intact.', happiness: 2),
    ],
  ),
  GameEvent(
    id: 'car_crash',
    title: 'The junction',
    body: 'A car runs a red light and you have half a second to react. Metal, '
        'glass, and then a strange quiet.',
    minAge: 18,
    maxAge: 80,
    category: 'health',
    choices: [
      EventChoice('Swerve', [
        Outcome(weight: 3, text: 'You clip the barrier and walk away with a '
            'cracked rib and a lifelong habit of checking both ways twice.',
            health: -10, happiness: -4, money: -3000),
        Outcome(text: 'The impact is severe. Months of recovery, plates and '
            'screws, and a new relationship with your own body.', health: -25,
            happiness: -10, money: -15000),
      ]),
      EventChoice.sure('Brake hard', 'The tyres scream, the car stops six '
          'inches short. You sit there shaking for ten minutes.',
          health: -2, happiness: -3),
    ],
  ),
  GameEvent(
    id: 'found_wallet',
    title: 'The wallet',
    body: 'A wallet on the pavement, thick with cash and a driving licence with '
        'an address two streets away.',
    minAge: 10,
    maxAge: 80,
    category: 'money',
    once: true,
    choices: [
      EventChoice.sure('Return it in person', 'The owner is an elderly man who '
          'insists you take \$100 and tells you a story about the war. You '
          'leave feeling taller.', money: 100, karma: 10, happiness: 8),
      EventChoice('Keep the cash and bin the wallet', [
        Outcome(weight: 3, text: 'You keep \$340 and spend it on nothing '
            'memorable.', money: 340, karma: -8, happiness: -1),
        Outcome(text: 'The wallet had a tracker. A very awkward conversation '
            'with the police follows.', karma: -10, happiness: -8,
            money: -200),
      ]),
      EventChoice.sure('Hand it to the police', 'You do the correct, boring '
          'thing. Nothing happens, which is the point.', karma: 5,
          happiness: 2),
    ],
  ),
  GameEvent(
    id: 'neighbour_noise',
    title: '4am drumming',
    body: 'Your neighbour has taken up drumming. At 4am. Every day. You have '
        'not slept properly in a fortnight.',
    minAge: 20,
    maxAge: 80,
    category: 'life',
    choices: [
      EventChoice.sure('Knock and talk to them', 'They are mortified and buy '
          'soundproofing. You end up as friends and they teach you a basic '
          'beat.', happiness: 5, smarts: 2),
      EventChoice('Escalate to the landlord', [
        Outcome(weight: 2, text: 'The landlord issues a warning and the drumming '
            'stops. Awkward in the hallway forever.', happiness: 3),
        Outcome(text: 'Nothing happens except that your neighbour now hates you '
            'and drums louder.', happiness: -6),
      ]),
      EventChoice.sure('Buy noise-cancelling headphones', 'You spend \$300 and '
          'reclaim your sleep. Modern problems, modern solutions.',
          money: -300, happiness: 4),
    ],
  ),
];

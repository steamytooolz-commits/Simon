import '../models/event.dart';

/// Teenage events, ages 13-17.
final List<GameEvent> kTeenEvents = <GameEvent>[
  GameEvent(
    id: 'first_crush',
    title: 'A note in your locker',
    body: 'A folded note falls out of your locker. It is from someone in your '
        'chemistry class and it says, simply, "do you want to get coffee?"',
    minAge: 14,
    maxAge: 18,
    category: 'love',
    once: true,
    choices: [
      EventChoice('Say yes', [
        Outcome(weight: 2, text: 'Coffee becomes a three-hour walk, and then '
            'texting until 2am. Your first real crush.', happiness: 12, looks: 2),
        Outcome(text: 'The coffee is awkward. You have nothing to say. But you '
            'both laugh about it later, which is arguably better.',
            happiness: 4, smarts: 2),
      ]),
      EventChoice.sure('Say no politely', 'You fold the note away. Part of you '
          'wonders for years what would have happened.', happiness: -1),
      EventChoice.sure('Ignore it', 'You never find out who wrote it. The '
          'mystery gets bigger every year.', smarts: 1, happiness: -2),
    ],
  ),
  GameEvent(
    id: 'party_invite',
    title: 'The party on Ashfield Road',
    body: 'The most popular kid in school is throwing a party. Their parents '
        'are away. Half the year is going, and there will be alcohol.',
    minAge: 15,
    maxAge: 17,
    category: 'teen',
    choices: [
      EventChoice('Go and let loose', [
        Outcome(weight: 2, text: 'You dance badly, make four new friends and '
            'lose your jacket. Best night of the year.', happiness: 10,
            looks: 2, health: -3),
        Outcome(text: 'Someone calls the police. You are escorted home in the '
            'back of a cruiser. Your parents are waiting on the porch.',
            karma: -5, happiness: -6, money: -200),
      ]),
      EventChoice.sure('Go, stay sober, drive people home', 'You become the '
          'person everyone trusts. Six people owe you favours for life.',
          karma: 6, happiness: 4, smarts: 2),
      EventChoice.sure('Stay home and study', 'You finish the problem set and '
          'get an A. On Monday the party stories are already stale.',
          smarts: 5, happiness: -2),
    ],
  ),
  GameEvent(
    id: 'exam_cheat',
    title: 'The answer key',
    body: 'A classmate photographed the final exam answers. They are offering '
        'them to you for \$20. The exam is tomorrow and you are not ready.',
    minAge: 14,
    maxAge: 18,
    category: 'teen',
    choices: [
      EventChoice('Buy the answers', [
        Outcome(weight: 2, text: 'You score a 98. Nobody questions it, and you '
            'quietly hate the number.', smarts: -3, karma: -6, money: -20,
            happiness: -2),
        Outcome(text: 'The teacher notices identical answers on three papers. '
            'You all get zeroes and a parent meeting.', smarts: -2, karma: -4,
            happiness: -8),
      ]),
      EventChoice.sure('Study all night instead', 'You get a 74. It is honest '
          'and exhausting and you sleep for twelve hours afterwards.',
          smarts: 4, happiness: 1, health: -2),
      EventChoice.sure('Report it', 'The classmate is disqualified. Half the '
          'year hates you for a month. The teacher never forgets it.',
          karma: 6, happiness: -2, smarts: 2),
    ],
  ),
  GameEvent(
    id: 'sneak_out',
    title: 'The window',
    body: 'It is 11pm and your friends are outside throwing pebbles at your '
        'window. Your parents are asleep downstairs.',
    minAge: 14,
    maxAge: 17,
    category: 'teen',
    choices: [
      EventChoice('Sneak out', [
        Outcome(weight: 2, text: 'You spend the night on a rooftop talking '
            'about everything. You get back at 5am undiscovered.',
            happiness: 9, health: -2),
        Outcome(text: 'The stairs creak. Your dad is standing in the kitchen in '
            'the dark, arms crossed.', happiness: -7, karma: -3),
      ]),
      EventChoice.sure('Text them to go home', 'You watch their torchlight '
          'disappear down the street and feel oddly adult about it.',
          smarts: 3, happiness: -1),
    ],
  ),
  GameEvent(
    id: 'driving_test',
    title: 'Driving test',
    body: 'Parallel parking. A stop sign. A very silent examiner with a '
        'clipboard. Your palms are sweating.',
    minAge: 16,
    maxAge: 19,
    category: 'teen',
    once: true,
    choices: [
      EventChoice('Take the test', [
        Outcome(weight: 3, text: 'You pass first time. The freedom is dizzying.',
            happiness: 8, smarts: 2),
        Outcome(weight: 2, text: 'You clip the kerb and fail. The examiner says '
            '"see you in a month" in a way that stings.', happiness: -4,
            money: -80),
      ]),
      EventChoice.sure('Put it off another year', 'You keep taking the bus. '
          'You save money, and you never learn to park.', money: 400, smarts: -1),
    ],
  ),
  GameEvent(
    id: 'band_audition',
    title: 'Garage band',
    body: 'Three kids from school need a fourth member. They are loud, they '
        'are terrible, and they are the most alive thing you have ever seen.',
    minAge: 14,
    maxAge: 19,
    category: 'teen',
    once: true,
    choices: [
      EventChoice('Audition', [
        Outcome(weight: 2, text: 'You are in. Your first gig is a birthday party '
            'and you play the same song six times. You never feel more yourself.',
            happiness: 10, fame: 3, looks: 2),
        Outcome(text: 'You freeze at the audition. They are kind about it. You '
            'still hear the tape in your head at 2am for years.',
            happiness: -3, smarts: 2),
      ]),
      EventChoice.sure('Decline, too much going on', 'You go to their gigs '
          'instead and become the person who films everything. You are in every '
          'photo from that era.', happiness: 3),
    ],
  ),
  GameEvent(
    id: 'sports_tryout',
    title: 'Team tryouts',
    body: 'The coach is watching everyone run laps. There is one spot left on '
        'the squad.',
    minAge: 13,
    maxAge: 18,
    category: 'teen',
    choices: [
      EventChoice('Leave everything on the track', [
        Outcome(weight: 2, text: 'You make the team. Two seasons of practices '
            'make you stronger than you have ever been.', health: 8, looks: 4,
            happiness: 5, fame: 2),
        Outcome(text: 'You pull a hamstring halfway through and watch from the '
            'bench. The disappointment lingers.', health: -6, happiness: -4),
      ]),
      EventChoice.sure('Try out casually', 'You do not make it, but the coach '
          'remembers your attitude and offers you team manager. You learn how '
          'teams actually work.', smarts: 4, happiness: 2),
    ],
  ),
  GameEvent(
    id: 'social_post',
    title: 'That post',
    body: 'You post something honest about your family at 1am. By morning it '
        'has a hundred likes and your aunt has screenshotted it.',
    minAge: 14,
    maxAge: 22,
    category: 'teen',
    choices: [
      EventChoice('Leave it up', [
        Outcome(weight: 2, text: 'A dozen people message you saying they feel '
            'the same. You are less alone than you thought.', happiness: 6,
            fame: 3, karma: 2),
        Outcome(text: 'It becomes a family argument that lasts until Christmas.',
            happiness: -6, karma: -2),
      ]),
      EventChoice.sure('Delete it immediately', 'You delete it and apologise to '
          'your mother. The relief is enormous.', happiness: 2),
    ],
  ),
];

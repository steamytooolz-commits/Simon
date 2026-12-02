import '../models/event.dart';

/// Childhood events, ages 0-12.
final List<GameEvent> kChildhoodEvents = <GameEvent>[
  GameEvent(
    id: 'first_word',
    title: 'Your first word',
    body: 'You are two years old. Your parents lean in, phones raised, waiting '
        'for the moment that will be retold at every family dinner for decades.',
    minAge: 2,
    maxAge: 3,
    category: 'child',
    once: true,
    choices: [
      EventChoice.sure('Say "mama"', 'Your mother cries. The video goes viral '
          'in the family group chat. You are adored.', happiness: 4, money: 200),
      EventChoice.sure('Say "no"', 'Your first word is a refusal. Your parents '
          'laugh nervously. A lifelong negotiator is born.', smarts: 3, happiness: 1),
      EventChoice.sure('Stay silent', 'You stare at the camera and say nothing. '
          'The family decides you are mysterious.', smarts: 2),
    ],
  ),
  GameEvent(
    id: 'sandbox_bully',
    title: 'The sandbox incident',
    body: 'A bigger kid kicks over your sandcastle at the park and laughs. '
        'Other children are watching.',
    minAge: 5,
    maxAge: 9,
    category: 'child',
    choices: [
      EventChoice('Rebuild it bigger', [
        Outcome(text: 'You rebuild a fortress with a moat. The bully is '
            'impressed and asks to help.', happiness: 6, smarts: 2, karma: 3),
        Outcome(weight: 2, text: 'You rebuild it and the kid kicks it over '
            'again. You learn that persistence has a cost.',
            happiness: -4, health: -1),
      ]),
      EventChoice('Kick him back', [
        Outcome(text: 'You kick. He cries. A teacher sees everything and calls '
            'your parents. Your reputation as a scrapper begins.', karma: -6,
            happiness: 2, money: -50),
      ]),
      EventChoice.sure('Walk away', 'You walk to the swings and make two new '
          'friends on the way.', happiness: 3, smarts: 2, karma: 2),
    ],
  ),
  GameEvent(
    id: 'report_card',
    title: 'Report card day',
    body: 'Your grades are mediocre. Your parents are holding the envelope '
        'like it is evidence in a trial.',
    minAge: 7,
    maxAge: 12,
    category: 'child',
    choices: [
      EventChoice('Tell the truth', [
        Outcome(weight: 2, text: 'They ground you for a week but respect the '
            'honesty. You use the time to actually study.', smarts: 4,
            happiness: -2, karma: 3),
        Outcome(text: 'They are disappointed, but the conversation ends with a '
            'tutor and a promise. Your grades climb.', smarts: 5, money: -300,
            happiness: -1),
      ]),
      EventChoice('Hide it in a drawer', [
        Outcome(text: 'The drawer is found during laundry day. The fallout is '
            'worse than the original grade.', happiness: -6, karma: -3),
        Outcome(weight: 2, text: 'Nobody notices. You learn that problems can '
            'be buried, which is not always a good lesson.', happiness: 1,
            smarts: -2),
      ]),
      EventChoice('Say the teacher hates you', [
        Outcome(text: 'Your parents call the school. The teacher, it turns out, '
            'liked you. You are now known as a liar.', karma: -5, happiness: -3),
        Outcome(weight: 2, text: 'Your parents believe you and complain to the '
            'principal. The teacher quietly marks you down all year.',
            smarts: -3, happiness: -2),
      ]),
    ],
  ),
  GameEvent(
    id: 'pet_request',
    title: 'A dog at the shelter',
    body: 'A scruffy dog presses its nose against the shelter glass and looks '
        'straight at you. Your parents say "ask us when you can look after it".',
    minAge: 6,
    maxAge: 13,
    category: 'child',
    once: true,
    choices: [
      EventChoice.sure('Promise to do everything', 'You get the dog. For two '
          'weeks you keep every promise. Then your parents do the walks. Still, '
          'the dog loves you most.', happiness: 10, health: 2, money: -400),
      EventChoice.sure('Be honest that you will forget', 'Your parents respect '
          'it and let you volunteer at the shelter instead. You learn how much '
          'work animals actually are.', smarts: 3, happiness: 3),
      EventChoice.sure('Get a goldfish instead', 'The goldfish is named after '
          'a president and lives for nine years. Surprisingly formative.',
          happiness: 4, smarts: 1),
    ],
  ),
  GameEvent(
    id: 'tree_fall',
    title: 'The climbing tree',
    body: 'You are halfway up the tallest tree in the neighbourhood. Every kid '
        'on the street is watching from the bottom, chanting your name.',
    minAge: 7,
    maxAge: 12,
    category: 'child',
    choices: [
      EventChoice('Go higher', [
        Outcome(weight: 3, text: 'You make it to the top branch. For one whole '
            'afternoon you are a legend.', happiness: 8, fame: 2),
        Outcome(weight: 2, text: 'A branch snaps. You land badly and spend six '
            'weeks in a cast, signing it with everyone in class.', health: -12,
            happiness: -3),
      ]),
      EventChoice.sure('Climb down', 'You climb down to jeers, then discover '
          'someone brought snacks. You are the smart one with the good idea.',
          smarts: 2, happiness: 2),
    ],
  ),
  GameEvent(
    id: 'talent_show',
    title: 'School talent show',
    body: 'The sign-up sheet for the talent show has one empty line. The whole '
        'class is looking at you.',
    minAge: 8,
    maxAge: 12,
    category: 'child',
    once: true,
    choices: [
      EventChoice('Sign up and sing', [
        Outcome(weight: 2, text: 'You hit every note. The hall cheers. For the '
            'first time you taste applause.', happiness: 10, fame: 4, looks: 2),
        Outcome(text: 'Your voice cracks in the first bar. You finish anyway. '
            'People respect the nerve, and you learn that cringe is survivable.',
            happiness: -2, smarts: 3),
      ]),
      EventChoice.sure('Sign up and do a magic trick', 'The trick fails and '
          'you accidentally saw the principal in half. Metaphorically. The '
          'laughter is real and surprisingly warm.', happiness: 5, fame: 2),
      EventChoice.sure('Leave the line empty', 'Nobody signs up. The show is '
          'cancelled. You feel a tiny, private regret that you remember for '
          'years.', happiness: -2),
    ],
  ),
  GameEvent(
    id: 'caught_lying',
    title: 'The broken vase',
    body: 'The hallway vase is in pieces. You are the only one home. Your '
        'parents will be back in an hour.',
    minAge: 5,
    maxAge: 11,
    category: 'child',
    choices: [
      EventChoice.sure('Own up immediately', 'You sweep up the pieces and '
          'confess. They are annoyed, then proud of you for saying it. Trust '
          'compounds.', karma: 4, happiness: 2),
      EventChoice('Blame the cat', [
        Outcome(text: 'The cat is exonerated by a vet with a grudge. You are '
            'caught and your allowance is docked for a month.', karma: -5,
            money: -100, happiness: -3),
        Outcome(weight: 2, text: 'The cat takes the fall. You keep the secret, '
            'and it sits in your chest for years.', karma: -4, happiness: 1),
      ]),
    ],
  ),
  GameEvent(
    id: 'video_games',
    title: 'The new console',
    body: 'Your friend got the new console and has not stopped talking about it. '
        'You have enough birthday money to buy one. Barely.',
    minAge: 9,
    maxAge: 15,
    category: 'child',
    choices: [
      EventChoice.sure('Buy it', 'You play all summer. Your reflexes are '
          'sharpshooter-fast and your homework is not.', money: -450,
          happiness: 8, smarts: -2, health: -2),
      EventChoice.sure('Buy books instead', 'You buy three novels and end up '
          'reading them twice. Your imagination gets a growth spurt.',
          smarts: 6, happiness: 3),
      EventChoice.sure('Save the money', 'You keep the cash in a shoebox. It is '
          'boring now and useful later.', smarts: 2),
    ],
  ),
  GameEvent(
    id: 'school_fight',
    title: 'Behind the gym',
    body: 'A kid has been spreading rumours about your family. He is waiting '
        'behind the gym with two friends.',
    minAge: 11,
    maxAge: 16,
    category: 'child',
    choices: [
      EventChoice('Fight him', [
        Outcome(weight: 2, text: 'You win. The rumours stop. The suspension is '
            'worth it, or so you tell yourself.', health: -4, karma: -4,
            happiness: 4, fame: 3),
        Outcome(text: 'You lose. Badly. The rumour becomes a different rumour, '
            'about you losing.', health: -8, happiness: -6),
      ]),
      EventChoice.sure('Talk to a teacher', 'The ringleader is suspended. Some '
          'kids call you a snitch, but the rumours die.', karma: 5, smarts: 3,
          happiness: 2),
      EventChoice.sure('Ignore him completely', 'You walk past like he does not '
          'exist. It costs you nothing and infuriates him.', happiness: 3,
          smarts: 2),
    ],
  ),
];

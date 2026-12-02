import '../models/event.dart';

/// Prison, old age and universal events.
final List<GameEvent> kLateEvents = <GameEvent>[
  GameEvent(
    id: 'prison_fight',
    title: 'The yard',
    body: 'Someone twice your size wants your cigarettes and has decided that '
        'today is the day to prove something.',
    minAge: 18,
    maxAge: 70,
    inPrison: true,
    category: 'crime',
    choices: [
      EventChoice('Fight back', [
        Outcome(weight: 2, text: 'You hold your own. The yard leaves you alone '
            'for the rest of your sentence.', health: -8, fame: 3, karma: -2),
        Outcome(text: 'You are badly beaten and spend a week in the infirmary.',
            health: -16, happiness: -8),
      ]),
      EventChoice.sure('Give up the cigarettes', 'You hand them over and keep '
          'your teeth. It stings, and it is the smart play.',
          happiness: -3, smarts: 3),
      EventChoice.sure('Call for the guard', 'The guards intervene. You are '
          'labelled a snitch and moved to another wing.', karma: 3,
          happiness: -4),
    ],
  ),
  GameEvent(
    id: 'prison_library',
    title: 'The prison library',
    body: 'The library is three shelves and a broken chair, but the librarian '
        'lets you take as many books as you want.',
    minAge: 18,
    maxAge: 70,
    inPrison: true,
    category: 'crime',
    choices: [
      EventChoice.sure('Read everything you can', 'You get through forty books '
          'in a year and start writing letters to a university about a degree.',
          smarts: 12, happiness: 6),
      EventChoice.sure('Study for a qualification', 'You pass a vocational '
          'certificate with distinction. The certificate arrives in the post '
          'and you keep it for the rest of your life.', smarts: 10, karma: 5),
      EventChoice.sure('Lift weights instead', 'You come out of prison in the '
          'best shape of your life, which is a strange thing to be grateful '
          'for.', health: 10, looks: 5),
    ],
  ),
  GameEvent(
    id: 'parole',
    title: 'Parole hearing',
    body: 'A panel of three people will decide whether you walk out today. They '
        'have your file and your attitude is the only variable left.',
    minAge: 18,
    maxAge: 70,
    inPrison: true,
    category: 'crime',
    once: true,
    choices: [
      EventChoice('Show genuine remorse', [
        Outcome(weight: 2, text: 'The panel grants parole. You walk out into '
            'rain and stand in it for a full minute.', happiness: 12,
            special: 'parole'),
        Outcome(text: 'They deny it, citing a lack of insight. Another year.',
            happiness: -8),
      ]),
      EventChoice.sure('Argue that you were wrongly convicted', 'The panel '
          'disagrees with your assessment and denies parole immediately.',
          happiness: -6),
    ],
  ),
  GameEvent(
    id: 'retirement_party',
    title: 'The last day',
    body: 'Your colleagues have bought a cake and a card signed by people whose '
        'names you have already forgotten.',
    minAge: 60,
    maxAge: 75,
    category: 'elder',
    needsJob: true,
    once: true,
    choices: [
      EventChoice.sure('Give a speech and mean it', 'You thank them properly, '
          'cry a little, and walk out with your things in a cardboard box. '
          'Retirement begins.', happiness: 10, special: 'retire'),
      EventChoice.sure('Slip out at lunchtime', 'You leave the badge on the '
          'desk and disappear. Nobody notices for three days.', happiness: 2,
          special: 'retire'),
    ],
  ),
  GameEvent(
    id: 'grandkids',
    title: 'The next generation',
    body: 'Your child has had a child. You are holding a very small person who '
        'smells of milk and has your mother ears.',
    minAge: 48,
    maxAge: 90,
    category: 'elder',
    needsChild: true,
    once: true,
    choices: [
      EventChoice.sure('Become the devoted grandparent', 'You rearrange your '
          'whole week around them and discover a kind of love with no '
          'conditions attached.', happiness: 18, health: 3),
      EventChoice.sure('Offer help but keep your life', 'You babysit on '
          'Thursdays and travel the rest of the time. Everyone is happy.',
          happiness: 10, health: 2),
    ],
  ),
  GameEvent(
    id: 'health_decline',
    title: 'The stairs',
    body: 'You have started planning your day around the stairs. That is new, '
        'and it frightens you more than the doctor tone did.',
    minAge: 65,
    maxAge: 95,
    category: 'health',
    choices: [
      EventChoice.sure('Start physiotherapy and keep moving', 'It is boring '
          'and it hurts and it works. You stay independent for years longer.',
          health: 8, happiness: 4, money: -2000),
      EventChoice.sure('Take it easy', 'You rest more. The stairs win, slowly.',
          health: -6, happiness: -2),
    ],
  ),
  GameEvent(
    id: 'memoir',
    title: 'Someone suggests a memoir',
    body: 'Your grandchild asks what your life was like. You realise you have '
        'never actually written any of it down.',
    minAge: 65,
    maxAge: 95,
    category: 'elder',
    once: true,
    choices: [
      EventChoice.sure('Write it all down', 'Three hundred pages of ordinary '
          'and extraordinary things. Your family reads it for generations.',
          happiness: 12, fame: 4, smarts: 3),
      EventChoice.sure('Record voice notes instead', 'Your voice, telling the '
          'stories properly. It is the best thing you ever left behind.',
          happiness: 10),
      EventChoice.sure('Say it was nothing special', 'You wave it away. The '
          'stories go with you.', happiness: -3),
    ],
  ),
  GameEvent(
    id: 'old_friend_dies',
    title: 'One fewer',
    body: 'An old friend has died. You are one of the last people who remembers '
        'them at twenty-five.',
    minAge: 60,
    maxAge: 95,
    category: 'elder',
    choices: [
      EventChoice.sure('Go to the funeral and speak', 'You tell the story about '
          'the boat and everyone laughs through the tears. It is a good '
          'goodbye.', happiness: -4, karma: 6),
      EventChoice.sure('Send flowers and stay home', 'You cannot face it. You '
          'sit in your kitchen with the radio on.', happiness: -8),
    ],
  ),
  GameEvent(
    id: 'will',
    title: 'The will',
    body: 'A solicitor asks how you would like to divide what you have. It is '
        'more than you expected and less than it feels like.',
    minAge: 60,
    maxAge: 100,
    category: 'elder',
    once: true,
    choices: [
      EventChoice.sure('Leave it all to family', 'You sign, and feel the '
          'strange lightness of having sorted it out.', happiness: 6,
          karma: 4),
      EventChoice.sure('Split it between family and a cause', 'Half to your '
          'children, half to the school that gave you everything.',
          happiness: 8, karma: 8, money: -5000),
      EventChoice.sure('Spend it while you can', 'You book a very good holiday '
          'and tell the solicitor to come back next year.', money: -12000,
          happiness: 10),
    ],
  ),
  GameEvent(
    id: 'stray_dog',
    title: 'The dog follows you home',
    body: 'A thin, muddy dog has followed you for six blocks and is now sitting '
        'on your doorstep looking at you like it has made a decision.',
    minAge: 12,
    maxAge: 90,
    category: 'life',
    once: true,
    choices: [
      EventChoice.sure('Take it in', 'You name it after a character from a book. '
          'It sleeps at the end of your bed for the next eleven years.',
          money: -800, happiness: 12, health: 3, karma: 5),
      EventChoice.sure('Call the shelter', 'They find its owner two days later. '
          'You did the right thing and think about it for weeks.',
          karma: 5, happiness: 1),
      EventChoice.sure('Walk past', 'You close the door. The scratching stops '
          'eventually.', happiness: -4),
    ],
  ),
  GameEvent(
    id: 'fortune_teller',
    title: 'The fortune teller',
    body: 'A woman in a tiny shop off the high street offers to read your palm '
        'for \$40. She does not look like a fraud, which is somehow worse.',
    minAge: 18,
    maxAge: 85,
    category: 'life',
    once: true,
    choices: [
      EventChoice.sure('Pay for the reading', 'She tells you three things, two '
          'of which are obviously true and one of which you think about for '
          'twenty years.', money: -40, happiness: 3, smarts: 2),
      EventChoice.sure('Decline politely', 'You keep your \$40 and your sense '
          'of self.', smarts: 1),
    ],
  ),
  GameEvent(
    id: 'old_friend',
    title: 'A message out of nowhere',
    body: 'Someone you have not spoken to in fifteen years has found you online '
        'and wants to meet for coffee.',
    minAge: 26,
    maxAge: 80,
    category: 'life',
    once: true,
    choices: [
      EventChoice.sure('Meet them', 'They are exactly the same and entirely '
          'different. You talk for four hours and pick up where you left off.',
          happiness: 9, smarts: 2),
      EventChoice.sure('Reply but never commit to a date', 'The conversation '
          'fades after three messages, twice.', happiness: -1),
      EventChoice.sure('Ignore it', 'You leave the message unread for a month '
          'and then delete it.', happiness: -2),
    ],
  ),
  GameEvent(
    id: 'volunteer',
    title: 'The shelter needs hands',
    body: 'A notice on a community board asks for volunteers at the weekend. '
        'Nobody would know if you did not go.',
    minAge: 16,
    maxAge: 85,
    category: 'life',
    once: true,
    choices: [
      EventChoice.sure('Sign up', 'You spend every Saturday for two years '
          'serving breakfast to people who need it. It becomes the best part '
          'of your week.', karma: 12, happiness: 8),
      EventChoice.sure('Donate instead', 'You give money and stay home. It helps '
          'and costs you nothing but cash.', money: -500, karma: 5),
      EventChoice.sure('Not this time', 'You walk past the notice. It stays on '
          'the board for months.', happiness: -1),
    ],
  ),
  GameEvent(
    id: 'therapy',
    title: 'The first session',
    body: 'You have finally booked a therapist. The waiting room is beige and '
        'the clock is very loud.',
    minAge: 18,
    maxAge: 85,
    category: 'health',
    choices: [
      EventChoice.sure('Actually open up', 'It takes four sessions before you '
          'say anything true. Then a whole year of it, and you come out '
          'lighter.', happiness: 14, health: 6, money: -4000, karma: 2),
      EventChoice.sure('Talk about surface things and stop going', 'You go '
          'twice and cancel the third. The thing you did not say stays where it '
          'was.', money: -300, happiness: -2),
    ],
  ),
];

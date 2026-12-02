import 'dart:math' as math;

const List<String> kFemaleNames = [
  'Ava', 'Maya', 'Nora', 'Zoe', 'Lena', 'Iris', 'Chloe', 'Amara', 'Sofia',
  'Priya', 'Ines', 'Yara', 'Elena', 'Mila', 'Ruth', 'Talia', 'June', 'Ada',
  'Selma', 'Freya', 'Nia', 'Rosa', 'Dahlia', 'Hana', 'Noor', 'Bea', 'Livia',
  'Sana', 'Esme', 'Wren', 'Cleo', 'Margo', 'Odette', 'Paloma', 'Suki',
  'Tessa', 'Uma', 'Vera', 'Willa', 'Xena', 'Yvonne', 'Zara',
];

const List<String> kMaleNames = [
  'Elias', 'Noah', 'Kai', 'Milo', 'Oscar', 'Jonas', 'Theo', 'Ravi', 'Diego',
  'Omar', 'Luca', 'Felix', 'Arlo', 'Hugo', 'Ivan', 'Malik', 'Nico', 'Otto',
  'Pablo', 'Quinn', 'Reid', 'Samir', 'Tomas', 'Umar', 'Vince', 'Wade',
  'Xavi', 'Yusuf', 'Zane', 'Bram', 'Cyrus', 'Dante', 'Emil', 'Frank', 'Gus',
  'Hector', 'Idris', 'Jules', 'Kofi', 'Leon', 'Marco', 'Niall',
];

const List<String> kNeutralNames = [
  'Alex', 'Rowan', 'Sage', 'Ari', 'Blake', 'Casey', 'Drew', 'Ellis', 'Finley',
  'Gray', 'Harper', 'Indigo', 'Jade', 'Kit', 'Lane', 'Marlow', 'Noel', 'Onyx',
  'Parker', 'Reese', 'Rory', 'Sky', 'Tatum', 'Wren', 'Yael', 'Zion',
];

const List<String> kLastNames = [
  'Vance', 'Okafor', 'Moreau', 'Lindqvist', 'Rivas', 'Nakamura', 'Hale',
  'Duarte', 'Kowalski', 'Bennett', 'Alvarez', 'Fontaine', 'Mbeki', 'Novak',
  'Petrov', 'Quintero', 'Rossi', 'Sato', 'Thorne', 'Ueda', 'Vega', 'Whitlock',
  'Yilmaz', 'Zeller', 'Ashford', 'Brennan', 'Castillo', 'Dahl', 'Ellery',
  'Farrow', 'Goddard', 'Hollis', 'Ibarra', 'Jansen', 'Keller', 'Lombardi',
  'Mercer', 'Nash', 'Ortiz', 'Pryce', 'Rahman', 'Sinclair', 'Tovar',
];

String randomFirstName(String gender, math.Random rng) {
  if (gender == 'female') {
    return kFemaleNames[rng.nextInt(kFemaleNames.length)];
  }
  if (gender == 'male') {
    return kMaleNames[rng.nextInt(kMaleNames.length)];
  }
  return kNeutralNames[rng.nextInt(kNeutralNames.length)];
}

String randomFullName(String gender, math.Random rng) {
  final last = kLastNames[rng.nextInt(kLastNames.length)];
  return '${randomFirstName(gender, rng)} $last';
}

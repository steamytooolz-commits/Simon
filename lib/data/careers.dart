class Career {
  final String id;
  final String title;
  final String field;
  final int pay;
  final int minAge;
  final int smarts;
  final bool needsDegree;
  final List<String> ranks;

  const Career({
    required this.id,
    required this.title,
    required this.field,
    required this.pay,
    required this.minAge,
    required this.smarts,
    required this.ranks,
    this.needsDegree = false,
  });

  String rankFor(int level) {
    if (ranks.isEmpty) return title;
    final i = level.clamp(0, ranks.length - 1);
    return ranks[i];
  }

  int payFor(int level) {
    final multiplier = 1 + (level * 0.55);
    return (pay * multiplier).round();
  }
}

const List<Career> kCareers = [
  Career(id: 'crew', title: 'Fast Food Crew', field: 'Service', pay: 23000, minAge: 16, smarts: 15, ranks: ['Crew Member', 'Shift Lead', 'Assistant Manager', 'Store Manager']),
  Career(id: 'retail', title: 'Retail Associate', field: 'Service', pay: 27000, minAge: 16, smarts: 25, ranks: ['Sales Assistant', 'Senior Associate', 'Floor Manager', 'Store Owner']),
  Career(id: 'barista', title: 'Barista', field: 'Hospitality', pay: 29000, minAge: 16, smarts: 30, ranks: ['Barista', 'Head Barista', 'Cafe Manager', 'Cafe Owner']),
  Career(id: 'driver', title: 'Delivery Driver', field: 'Logistics', pay: 32000, minAge: 18, smarts: 30, ranks: ['Courier', 'Route Driver', 'Fleet Lead', 'Logistics Manager']),
  Career(id: 'mechanic', title: 'Mechanic', field: 'Trades', pay: 39000, minAge: 18, smarts: 40, ranks: ['Apprentice', 'Mechanic', 'Master Mechanic', 'Shop Owner']),
  Career(id: 'chef', title: 'Chef', field: 'Hospitality', pay: 41000, minAge: 18, smarts: 40, ranks: ['Line Cook', 'Sous Chef', 'Head Chef', 'Executive Chef']),
  Career(id: 'teacher', title: 'Teacher', field: 'Education', pay: 48000, minAge: 22, smarts: 65, needsDegree: true, ranks: ['Teacher', 'Senior Teacher', 'Department Head', 'Principal']),
  Career(id: 'nurse', title: 'Nurse', field: 'Healthcare', pay: 65000, minAge: 22, smarts: 65, needsDegree: true, ranks: ['Nurse', 'Charge Nurse', 'Nurse Manager', 'Director of Nursing']),
  Career(id: 'police', title: 'Police Officer', field: 'Public Service', pay: 54000, minAge: 21, smarts: 50, ranks: ['Cadet', 'Officer', 'Detective', 'Chief of Police']),
  Career(id: 'firefighter', title: 'Firefighter', field: 'Public Service', pay: 52000, minAge: 21, smarts: 45, ranks: ['Probationary', 'Firefighter', 'Lieutenant', 'Fire Chief']),
  Career(id: 'soldier', title: 'Soldier', field: 'Military', pay: 46000, minAge: 18, smarts: 45, ranks: ['Private', 'Sergeant', 'Captain', 'Colonel']),
  Career(id: 'designer', title: 'Product Designer', field: 'Technology', pay: 79000, minAge: 21, smarts: 62, needsDegree: true, ranks: ['Junior Designer', 'Designer', 'Lead Designer', 'Design Director']),
  Career(id: 'dev', title: 'Software Engineer', field: 'Technology', pay: 98000, minAge: 21, smarts: 75, needsDegree: true, ranks: ['Junior Engineer', 'Engineer', 'Staff Engineer', 'Engineering Lead']),
  Career(id: 'scientist', title: 'Research Scientist', field: 'Science', pay: 88000, minAge: 24, smarts: 80, needsDegree: true, ranks: ['Research Assistant', 'Scientist', 'Principal Scientist', 'Lab Director']),
  Career(id: 'doctor', title: 'Physician', field: 'Healthcare', pay: 205000, minAge: 26, smarts: 88, needsDegree: true, ranks: ['Resident', 'Physician', 'Senior Physician', 'Chief of Medicine']),
  Career(id: 'lawyer', title: 'Lawyer', field: 'Law', pay: 155000, minAge: 24, smarts: 82, needsDegree: true, ranks: ['Associate', 'Lawyer', 'Partner', 'Senior Partner']),
  Career(id: 'banker', title: 'Investment Banker', field: 'Finance', pay: 140000, minAge: 22, smarts: 78, needsDegree: true, ranks: ['Analyst', 'Associate', 'Vice President', 'Managing Director']),
  Career(id: 'realtor', title: 'Real Estate Agent', field: 'Sales', pay: 62000, minAge: 20, smarts: 45, ranks: ['Agent', 'Senior Agent', 'Broker', 'Brokerage Owner']),
  Career(id: 'actor', title: 'Actor', field: 'Entertainment', pay: 42000, minAge: 18, smarts: 40, ranks: ['Extra', 'Supporting Actor', 'Lead Actor', 'Movie Star']),
  Career(id: 'musician', title: 'Musician', field: 'Entertainment', pay: 31000, minAge: 16, smarts: 35, ranks: ['Busker', 'Session Player', 'Touring Artist', 'Superstar']),
  Career(id: 'athlete', title: 'Pro Athlete', field: 'Sport', pay: 92000, minAge: 18, smarts: 30, ranks: ['Rookie', 'Starter', 'All-Star', 'Legend']),
  Career(id: 'influencer', title: 'Influencer', field: 'Media', pay: 26000, minAge: 16, smarts: 30, ranks: ['Nobody', 'Micro Influencer', 'Creator', 'Mega Influencer']),
  Career(id: 'streamer', title: 'Streamer', field: 'Media', pay: 21000, minAge: 16, smarts: 25, ranks: ['Small Streamer', 'Affiliate', 'Partnered', 'Top Streamer']),
  Career(id: 'author', title: 'Author', field: 'Media', pay: 24000, minAge: 18, smarts: 60, ranks: ['Debut Author', 'Published Author', 'Bestseller', 'Literary Icon']),
  Career(id: 'pilot', title: 'Airline Pilot', field: 'Transport', pay: 128000, minAge: 23, smarts: 68, ranks: ['First Officer', 'Captain', 'Senior Captain', 'Chief Pilot']),
  Career(id: 'model', title: 'Model', field: 'Fashion', pay: 46000, minAge: 16, smarts: 25, ranks: ['Catalog Model', 'Runway Model', 'Campaign Model', 'Supermodel']),
  Career(id: 'ceo', title: 'Executive', field: 'Business', pay: 245000, minAge: 30, smarts: 80, needsDegree: true, ranks: ['Director', 'VP', 'Chief Officer', 'CEO']),
  Career(id: 'politician', title: 'Politician', field: 'Public Service', pay: 118000, minAge: 28, smarts: 70, needsDegree: true, ranks: ['Councillor', 'Mayor', 'Governor', 'President']),
];

Career? careerById(String? id) {
  if (id == null) return null;
  for (final c in kCareers) {
    if (c.id == id) return c;
  }
  return null;
}

const List<String> kMajors = [
  'Business',
  'Computer Science',
  'Engineering',
  'Biology',
  'Psychology',
  'Law',
  'Medicine',
  'Fine Arts',
  'Political Science',
];

const int kDegreeCost = 24000;
const int kDegreeYears = 4;

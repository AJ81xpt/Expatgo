class QuizCountryProfile {
  final String code;
  final String climate;
  final String budget;
  final String english;
  final String lifestyle;
  final List<String> priorities;

  const QuizCountryProfile({
    required this.code,
    required this.climate,
    required this.budget,
    required this.english,
    required this.lifestyle,
    required this.priorities,
  });
}

const quizProfiles = [
  QuizCountryProfile(
    code: 'PT',
    climate: 'Warm',
    budget: 'Medium',
    english: 'Medium',
    lifestyle: 'Beach',
    priorities: ['Lifestyle', 'Safety'],
  ),
  QuizCountryProfile(
    code: 'ES',
    climate: 'Warm',
    budget: 'Medium',
    english: 'Medium',
    lifestyle: 'City',
    priorities: ['Lifestyle'],
  ),
  QuizCountryProfile(
    code: 'TH',
    climate: 'Warm',
    budget: 'Low',
    english: 'Medium',
    lifestyle: 'Beach',
    priorities: ['Cost', 'Lifestyle'],
  ),
  QuizCountryProfile(
    code: 'MX',
    climate: 'Warm',
    budget: 'Low',
    english: 'Medium',
    lifestyle: 'Beach',
    priorities: ['Cost', 'Lifestyle'],
  ),
  QuizCountryProfile(
    code: 'AE',
    climate: 'Warm',
    budget: 'High',
    english: 'High',
    lifestyle: 'City',
    priorities: ['Career'],
  ),
  QuizCountryProfile(
    code: 'GB',
    climate: 'Cool',
    budget: 'High',
    english: 'High',
    lifestyle: 'City',
    priorities: ['Career', 'Safety'],
  ),
  QuizCountryProfile(
    code: 'US',
    climate: 'Varied',
    budget: 'High',
    english: 'High',
    lifestyle: 'City',
    priorities: ['Career'],
  ),
  QuizCountryProfile(
    code: 'GR',
    climate: 'Warm',
    budget: 'Medium',
    english: 'Medium',
    lifestyle: 'Beach',
    priorities: ['Lifestyle'],
  ),
  QuizCountryProfile(
    code: 'IT',
    climate: 'Warm',
    budget: 'Medium',
    english: 'Medium',
    lifestyle: 'City',
    priorities: ['Lifestyle'],
  ),
  QuizCountryProfile(
    code: 'ZA',
    climate: 'Warm',
    budget: 'Medium',
    english: 'High',
    lifestyle: 'City',
    priorities: ['Lifestyle'],
  ),
];
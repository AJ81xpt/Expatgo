class QuizRecommendation {
  final String personalityTitle;
  final String personalityDescription;
  final String topCountryCode;
  final List<String> alternativeCountryCodes;
  final int matchScore;
  final String whyItMatched;
  final Map<String, String> alternativeReasons;

  const QuizRecommendation({
    required this.personalityTitle,
    required this.personalityDescription,
    required this.topCountryCode,
    required this.alternativeCountryCodes,
    required this.matchScore,
    required this.whyItMatched,
    required this.alternativeReasons,
  });
}

QuizRecommendation buildRecommendation({
  required String lifestyle,
  required String climate,
  required String budget,
  required String english,
  required String priority,
}) {
  if (lifestyle == 'Beach' &&
      climate == 'Warm' &&
      budget != 'High' &&
      priority == 'Lifestyle') {
    return const QuizRecommendation(
      personalityTitle: 'Coastal Explorer',
      personalityDescription:
          'You thrive in warm, lifestyle-led places with a relaxed everyday vibe.',
      topCountryCode: 'PT',
      alternativeCountryCodes: ['ES', 'GR', 'MT'],
      matchScore: 92,
      whyItMatched: 'Warm climate • lifestyle fit • strong expat appeal',
      alternativeReasons: {
        'ES': 'Warm lifestyle with bigger-city variety',
        'GR': 'Relaxed pace with coastal living appeal',
        'MT': 'Sunny island living in English-friendly surroundings',
      },
    );
  }

  if (lifestyle == 'City' && priority == 'Career' && english == 'High') {
    return const QuizRecommendation(
      personalityTitle: 'Global Professional',
      personalityDescription:
          'You want opportunity, energy, and places that support ambitious international living.',
      topCountryCode: 'GB',
      alternativeCountryCodes: ['DE', 'NL', 'CA'],
      matchScore: 90,
      whyItMatched: 'Career focus • strong English support • big-city pathways',
      alternativeReasons: {
        'DE': 'Strong career options with structured systems',
        'NL': 'International work culture and expat-friendly environment',
        'CA': 'English-speaking pathways with broad opportunities',
      },
    );
  }

  if (budget == 'Low' && climate == 'Warm') {
    return const QuizRecommendation(
      personalityTitle: 'Budget Adventurer',
      personalityDescription:
          'You want strong value, flexibility, and a smart low-cost move.',
      topCountryCode: 'MX',
      alternativeCountryCodes: ['PA', 'ZA', 'PT'],
      matchScore: 88,
      whyItMatched: 'Lower-cost potential • warm climate • lifestyle flexibility',
      alternativeReasons: {
        'PA': 'Practical option with warm-weather appeal',
        'ZA': 'Value-driven choice with varied lifestyle options',
        'PT': 'Lifestyle appeal with stronger Europe access',
      },
    );
  }

  if (english == 'High' && climate == 'Mixed' && priority == 'Safety') {
    return const QuizRecommendation(
      personalityTitle: 'Careful Planner',
      personalityDescription:
          'You prioritize stability, reassurance, and making a confident move decision.',
      topCountryCode: 'IE',
      alternativeCountryCodes: ['GB', 'CA', 'NZ'],
      matchScore: 91,
      whyItMatched: 'English support • strong comfort factor • reassuring fit',
      alternativeReasons: {
        'GB': 'Familiar language environment with broad options',
        'CA': 'Comfortable fit with strong quality-of-life appeal',
        'NZ': 'English-speaking lifestyle with calmer pace',
      },
    );
  }

  if (climate == 'Cool' && priority == 'Career') {
    return const QuizRecommendation(
      personalityTitle: 'Northern Strategist',
      personalityDescription:
          'You want structure, strong systems, and places with long-term stability.',
      topCountryCode: 'DE',
      alternativeCountryCodes: ['NL', 'SE', 'DK'],
      matchScore: 89,
      whyItMatched: 'Structured systems • career focus • long-term stability',
      alternativeReasons: {
        'NL': 'Strong international environment with practical systems',
        'SE': 'Stable systems with quality-of-life appeal',
        'DK': 'Structured, high-functioning environment',
      },
    );
  }

  if (priority == 'Lifestyle' && climate == 'Warm') {
    return const QuizRecommendation(
      personalityTitle: 'Sun-Seeking Strategist',
      personalityDescription:
          'You want quality of life, warmth, and a place that feels good to live in.',
      topCountryCode: 'ES',
      alternativeCountryCodes: ['PT', 'IT', 'GR'],
      matchScore: 90,
      whyItMatched: 'Warm climate • everyday lifestyle appeal • strong fit',
      alternativeReasons: {
        'PT': 'Relaxed living with strong expat popularity',
        'IT': 'Lifestyle-rich option with cultural depth',
        'GR': 'Warm, slower-paced living with coastal appeal',
      },
    );
  }

  return const QuizRecommendation(
    personalityTitle: 'Relocation Explorer',
    personalityDescription:
        'You are exploring what kind of country fit makes the most sense for your next chapter.',
    topCountryCode: 'PT',
    alternativeCountryCodes: ['ES', 'IT', 'GB'],
    matchScore: 84,
    whyItMatched: 'Balanced overall fit across lifestyle, access, and appeal',
    alternativeReasons: {
      'ES': 'Strong all-round lifestyle option',
      'IT': 'Rich lifestyle and cultural appeal',
      'GB': 'Career and language advantages',
    },
  );
}
int scoreSafety(String value) {
  switch (value.trim()) {
    case 'High':
      return 20;
    case 'Good':
      return 16;
    case 'Moderate':
      return 10;
    case 'Low':
      return 4;
    default:
      return 0;
  }
}

int scoreEnglish(String value) {
  switch (value.trim()) {
    case 'High':
      return 20;
    case 'Medium':
      return 12;
    case 'Low':
      return 5;
    default:
      return 0;
  }
}

int scoreClimate(String value) {
  switch (value.trim()) {
    case 'High':
      return 20;
    case 'Medium':
      return 14;
    case 'Medium-Low':
      return 9;
    case 'Low':
      return 4;
    default:
      return 0;
  }
}

int scoreCost(String code) {
  switch (code) {
    case 'MX':
      return 18;
    case 'PA':
      return 16;
    case 'ZA':
      return 15;
    case 'PT':
      return 14;
    case 'ES':
      return 13;
    case 'GR':
      return 13;
    case 'IT':
      return 11;
    case 'MT':
      return 10;
    case 'AE':
      return 10;
    case 'DE':
      return 9;
    case 'FR':
      return 9;
    case 'NL':
      return 8;
    case 'CA':
      return 8;
    case 'IE':
      return 7;
    case 'GB':
      return 7;
    case 'SE':
      return 7;
    case 'AU':
      return 7;
    case 'NZ':
      return 7;
    case 'DK':
      return 6;
    default:
      return 10;
  }
}

const Map<String, int> _expatScores = {
  'PT': 92,
  'ES': 90,
  'IT': 83,
  'GR': 84,
  'MT': 86,
  'IE': 88,
  'GB': 87,
  'DE': 89,
  'NL': 90,
  'FR': 82,
  'SE': 84,
  'DK': 85,
  'CA': 88,
  'AU': 90,
  'NZ': 87,
  'AE': 78,
  'MX': 80,
  'PA': 79,
  'ZA': 70,
};

int countryExpatScore(String code) {
  return _expatScores[code] ?? 0;
}

String countryScoreLabel(int score) {
  if (score >= 90) return 'Excellent fit';
  if (score >= 80) return 'Strong fit';
  if (score >= 70) return 'Good potential';
  if (score >= 60) return 'Mixed fit';
  return 'Limited fit';
}
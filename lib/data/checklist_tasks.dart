const Map<String, List<String>> checklistByCountry = {
  // You can customize per country later
  'DEFAULT': [
    'Decide on the country',
    'Do I need a Visa? If yes, what type?',
    'Find accommodation',
    'Open a bank account',
    'Register for healthcare',
    'Get a local SIM',
    'Understand tax rules',
  ],
};

List<String> tasksForCountry(String countryCode) {
  return checklistByCountry[countryCode] ?? checklistByCountry['DEFAULT'] ?? const [];
}
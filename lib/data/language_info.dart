class LanguageInfo {
  final List<String> national;
  final String englishLevel;

  const LanguageInfo({
    required this.national,
    required this.englishLevel,
  });
}

const languageByCountry = {
  'PT': LanguageInfo(
    national: ['Portuguese'],
    englishLevel: 'High in Lisbon & Porto, moderate elsewhere.',
  ),
  'MT': LanguageInfo(
    national: ['Maltese', 'English'],
    englishLevel: 'English is official and widely spoken.',
  ),
  'ZA': LanguageInfo(
    national: ['English', 'Afrikaans', 'Zulu', 'Xhosa', 'Sotho', 'Tswana', 'Others'],
    englishLevel: 'English is official and widely spoken.',
  ),
};
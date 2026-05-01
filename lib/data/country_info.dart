class CountryInfo {
  final String capital;
  final String currency;
  final String population;
  final List<String> languages;
  final String englishLevel;

  const CountryInfo({
    required this.capital,
    required this.currency,
    required this.population,
    required this.languages,
    required this.englishLevel,
  });
}

const countryInfoByCode = {
  'PT': CountryInfo(
    capital: 'Lisbon',
    currency: 'Euro (€)',
    population: '10.3 million',
    languages: ['Portuguese'],
    englishLevel: 'High in Lisbon & Porto, moderate elsewhere.',
  ),
  'MT': CountryInfo(
    capital: 'Valletta',
    currency: 'Euro (€)',
    population: '540,000',
    languages: ['Maltese', 'English'],
    englishLevel: 'English is official and widely spoken.',
  ),
  'ZA': CountryInfo(
    capital: 'Pretoria / Cape Town / Bloemfontein',
    currency: 'South African Rand (ZAR)',
    population: '60 million',
    languages: ['Zulu', 'Xhosa', 'Afrikaans', 'English', 'Others'],
    englishLevel: 'English widely used in business and cities.',
  ),
};
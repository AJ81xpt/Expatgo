class CountryInsights {
  final String safety;
  final String healthcare;
  final String englishFriendliness;
  final String climateComfort;
  final String bestFor;

  final String scamRisk;
  final String emergencyNumber;
  final String advisoryUrl;

  const CountryInsights({
    required this.safety,
    required this.healthcare,
    required this.englishFriendliness,
    required this.climateComfort,
    required this.bestFor,
    required this.scamRisk,
    required this.emergencyNumber,
    required this.advisoryUrl,
  });
}

const Map<String, CountryInsights> countryInsightsByCode = {
  'PT': CountryInsights(
    safety: 'High',
    healthcare: 'Good',
    englishFriendliness: 'Medium-High',
    climateComfort: 'High',
    bestFor:
        'Warm climate, relaxed lifestyle, remote workers, and expats seeking quality of life.',
    scamRisk: 'Low',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.portaldascomunidades.mne.gov.pt',
  ),
  'ES': CountryInsights(
    safety: 'High',
    healthcare: 'Good',
    englishFriendliness: 'Medium',
    climateComfort: 'High',
    bestFor:
        'Sunny lifestyle, food, culture, and a strong mix of cities and coastal living.',
    scamRisk: 'Low',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.exteriores.gob.es',
  ),
  'IT': CountryInsights(
    safety: 'Good',
    healthcare: 'Good',
    englishFriendliness: 'Medium',
    climateComfort: 'High',
    bestFor:
        'Culture, lifestyle, food, and slower-paced everyday living.',
    scamRisk: 'Medium',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.esteri.it',
  ),
  'GR': CountryInsights(
    safety: 'Good',
    healthcare: 'Medium',
    englishFriendliness: 'Medium',
    climateComfort: 'High',
    bestFor:
        'Island and coastal living, sunshine, and a relaxed Mediterranean pace.',
    scamRisk: 'Medium',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.mfa.gr',
  ),
  'MT': CountryInsights(
    safety: 'Good',
    healthcare: 'Good',
    englishFriendliness: 'High',
    climateComfort: 'High',
    bestFor:
        'English-speaking island life, sunshine, and easy expat adjustment.',
    scamRisk: 'Low',
    emergencyNumber: '112',
    advisoryUrl: 'https://foreignandeu.gov.mt',
  ),
  'IE': CountryInsights(
    safety: 'High',
    healthcare: 'Good',
    englishFriendliness: 'High',
    climateComfort: 'Medium',
    bestFor:
        'English-speaking environment, strong comfort factor, and good international access.',
    scamRisk: 'Low',
    emergencyNumber: '112 / 999',
    advisoryUrl: 'https://www.dfa.ie',
  ),
  'GB': CountryInsights(
    safety: 'Good',
    healthcare: 'Good',
    englishFriendliness: 'High',
    climateComfort: 'Medium',
    bestFor:
        'Career opportunities, strong infrastructure, and an English-speaking environment.',
    scamRisk: 'Medium',
    emergencyNumber: '999 / 112',
    advisoryUrl: 'https://www.gov.uk',
  ),
  'DE': CountryInsights(
    safety: 'High',
    healthcare: 'Excellent',
    englishFriendliness: 'High',
    climateComfort: 'Medium-Low',
    bestFor:
        'Career growth, strong systems, engineering, tech, and long-term stability.',
    scamRisk: 'Low',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.auswaertiges-amt.de',
  ),
  'NL': CountryInsights(
    safety: 'High',
    healthcare: 'Excellent',
    englishFriendliness: 'High',
    climateComfort: 'Medium',
    bestFor:
        'International work culture, strong infrastructure, and expat-friendly urban living.',
    scamRisk: 'Low',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.government.nl',
  ),
  'FR': CountryInsights(
    safety: 'Good',
    healthcare: 'Excellent',
    englishFriendliness: 'Medium',
    climateComfort: 'Medium',
    bestFor: 'Culture, lifestyle, food, and strong public systems.',
    scamRisk: 'Medium',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.diplomatie.gouv.fr',
  ),
  'SE': CountryInsights(
    safety: 'High',
    healthcare: 'Excellent',
    englishFriendliness: 'High',
    climateComfort: 'Medium-Low',
    bestFor:
        'Tech jobs, quality of life, strong systems, and progressive urban living.',
    scamRisk: 'Low',
    emergencyNumber: '112',
    advisoryUrl: 'https://www.government.se',
  ),
  'DK': CountryInsights(
    safety: 'High',
    healthcare: 'Excellent',
    englishFriendliness: 'High',
    climateComfort: 'Medium-Low',
    bestFor:
        'Work-life balance, high-functioning systems, and strong public services.',
    scamRisk: 'Low',
    emergencyNumber: '112',
    advisoryUrl: 'https://um.dk',
  ),
  'CA': CountryInsights(
    safety: 'High',
    healthcare: 'Good',
    englishFriendliness: 'High',
    climateComfort: 'Medium-Low',
    bestFor:
        'English-speaking pathways, broad opportunities, and high everyday comfort.',
    scamRisk: 'Low',
    emergencyNumber: '911',
    advisoryUrl: 'https://travel.gc.ca',
  ),
  'AU': CountryInsights(
    safety: 'High',
    healthcare: 'Good',
    englishFriendliness: 'High',
    climateComfort: 'High',
    bestFor:
        'English-speaking lifestyle, strong salaries, sunshine, and good quality of life.',
    scamRisk: 'Low',
    emergencyNumber: '000',
    advisoryUrl: 'https://www.smartraveller.gov.au',
  ),
  'NZ': CountryInsights(
    safety: 'High',
    healthcare: 'Good',
    englishFriendliness: 'High',
    climateComfort: 'Medium',
    bestFor:
        'English-speaking lifestyle, calmer pace, and strong natural surroundings.',
    scamRisk: 'Low',
    emergencyNumber: '111',
    advisoryUrl: 'https://www.safetravel.govt.nz',
  ),
  'AE': CountryInsights(
    safety: 'High',
    healthcare: 'Good',
    englishFriendliness: 'High',
    climateComfort: 'Medium',
    bestFor:
        'Tax advantages, international careers, and high expat familiarity.',
    scamRisk: 'Low',
    emergencyNumber: '999',
    advisoryUrl: 'https://u.ae',
  ),
  'MX': CountryInsights(
    safety: 'Moderate',
    healthcare: 'Medium',
    englishFriendliness: 'Medium',
    climateComfort: 'High',
    bestFor:
        'Warm climate, lower-cost living potential, and flexible lifestyle options.',
    scamRisk: 'Medium',
    emergencyNumber: '911',
    advisoryUrl: 'https://www.gob.mx',
  ),
  'PA': CountryInsights(
    safety: 'Good',
    healthcare: 'Medium',
    englishFriendliness: 'Medium',
    climateComfort: 'High',
    bestFor:
        'Warm climate, practical relocation appeal, and lower-cost potential.',
    scamRisk: 'Medium',
    emergencyNumber: '911',
    advisoryUrl: 'https://www.gob.pa',
  ),
  'ZA': CountryInsights(
    safety: 'Moderate',
    healthcare: 'Medium',
    englishFriendliness: 'High',
    climateComfort: 'High',
    bestFor:
        'Value, English-speaking access, and lifestyle variety with careful city choice.',
    scamRisk: 'Medium',
    emergencyNumber: '112 / 10111',
    advisoryUrl: 'https://www.dirco.gov.za',
  ),
};
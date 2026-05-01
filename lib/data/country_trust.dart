class CountryTrustNote {
  final String safetyLevel;
  final String safetyNote;
  final String sourceLabel;

  const CountryTrustNote({
    required this.safetyLevel,
    required this.safetyNote,
    required this.sourceLabel,
  });
}

const Map<String, CountryTrustNote> countryTrustByCode = {
  'PT': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Portugal is widely regarded as one of the safer countries in Europe, though city and neighborhood differences still matter.',
    sourceLabel: 'Global Peace Index / OECD / government guidance',
  ),
  'ES': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Spain is generally regarded as safe overall, with typical city-by-city variation.',
    sourceLabel: 'Global Peace Index / OECD / government guidance',
  ),
  'IT': CountryTrustNote(
    safetyLevel: 'Good',
    safetyNote:
        'Italy is generally manageable for expats, though larger cities and tourist areas vary.',
    sourceLabel: 'Government guidance / public safety sources',
  ),
  'GR': CountryTrustNote(
    safetyLevel: 'Good',
    safetyNote:
        'Generally comfortable for expats, though larger cities and tourist areas can vary.',
    sourceLabel: 'Government guidance / public safety sources',
  ),
  'MT': CountryTrustNote(
    safetyLevel: 'Good',
    safetyNote:
        'Often seen as comfortable and manageable for expats, though density and traffic can affect daily experience.',
    sourceLabel: 'Government guidance / public safety sources',
  ),
  'IE': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Ireland is generally considered safe overall, with local variation as in any country.',
    sourceLabel: 'Global Peace Index / government guidance',
  ),
  'GB': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'The UK is generally considered safe overall, though large cities vary by area and awareness is important.',
    sourceLabel: 'UK government / public safety data',
  ),
  'DE': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Germany is generally regarded as safe overall, with well-functioning systems and normal city variation.',
    sourceLabel: 'Global Peace Index / OECD / government guidance',
  ),
  'NL': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'The Netherlands is generally seen as safe and comfortable for expats, with typical urban variation.',
    sourceLabel: 'Global Peace Index / government guidance',
  ),
  'FR': CountryTrustNote(
    safetyLevel: 'Good',
    safetyNote:
        'France is generally manageable overall, though larger cities and tourist areas can vary.',
    sourceLabel: 'Government guidance / public safety sources',
  ),
  'SE': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Sweden is generally considered safe overall, with some urban variation and normal city precautions.',
    sourceLabel: 'Global Peace Index / OECD / government guidance',
  ),
  'DK': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Denmark is widely regarded as very safe, with strong public trust and low violent crime levels.',
    sourceLabel: 'Global Peace Index / OECD / government guidance',
  ),
  'CA': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Canada is generally considered safe overall, with strong everyday comfort and typical urban variation.',
    sourceLabel: 'Government guidance / OECD / public safety sources',
  ),
  'AU': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'Australia is generally regarded as safe overall, with good everyday comfort and city-by-city variation.',
    sourceLabel: 'Government guidance / OECD / public safety sources',
  ),
  'NZ': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'New Zealand is generally considered safe overall and comfortable for expats.',
    sourceLabel: 'Global Peace Index / government guidance',
  ),
  'AE': CountryTrustNote(
    safetyLevel: 'High',
    safetyNote:
        'The UAE is generally seen as stable and comfortable for expats, though costs can be a bigger concern than safety.',
    sourceLabel: 'Government guidance / public safety sources',
  ),
  'MX': CountryTrustNote(
    safetyLevel: 'Moderate',
    safetyNote:
        'Experiences vary significantly by city and region, so local research is essential.',
    sourceLabel: 'Government travel advice / public safety sources',
  ),
  'PA': CountryTrustNote(
    safetyLevel: 'Good',
    safetyNote:
        'Often considered manageable for expats, though urban areas still vary by neighborhood.',
    sourceLabel: 'Government guidance / public safety sources',
  ),
  'ZA': CountryTrustNote(
    safetyLevel: 'Moderate',
    safetyNote:
        'Urban crime can be high in some areas. Neighborhood choice and local caution matter a lot.',
    sourceLabel: 'Government travel advice / public safety sources',
  ),
};
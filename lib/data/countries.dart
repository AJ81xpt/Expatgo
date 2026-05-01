class Country {
  final String code;
  final String name;
  final String flag;
  final String region;
  final String currencyCode;

  const Country({
    required this.code,
    required this.name,
    required this.flag,
    required this.region,
    required this.currencyCode,
  });
}

final countries = [
  Country(code: 'PT', name: 'Portugal', flag: '🇵🇹', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'ES', name: 'Spain', flag: '🇪🇸', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'IT', name: 'Italy', flag: '🇮🇹', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'GR', name: 'Greece', flag: '🇬🇷', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'MT', name: 'Malta', flag: '🇲🇹', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'IE', name: 'Ireland', flag: '🇮🇪', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'GB', name: 'United Kingdom', flag: '🇬🇧', region: 'Europe', currencyCode: 'GBP'),

  Country(code: 'DE', name: 'Germany', flag: '🇩🇪', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'NL', name: 'Netherlands', flag: '🇳🇱', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'FR', name: 'France', flag: '🇫🇷', region: 'Europe', currencyCode: 'EUR'),
  Country(code: 'SE', name: 'Sweden', flag: '🇸🇪', region: 'Europe', currencyCode: 'SEK'),
  Country(code: 'DK', name: 'Denmark', flag: '🇩🇰', region: 'Europe', currencyCode: 'DKK'),

  Country(code: 'CA', name: 'Canada', flag: '🇨🇦', region: 'North America', currencyCode: 'CAD'),
  Country(code: 'AU', name: 'Australia', flag: '🇦🇺', region: 'Oceania', currencyCode: 'AUD'),
  Country(code: 'NZ', name: 'New Zealand', flag: '🇳🇿', region: 'Oceania', currencyCode: 'NZD'),
  Country(code: 'AE', name: 'United Arab Emirates', flag: '🇦🇪', region: 'Middle East', currencyCode: 'AED'),

  Country(code: 'MX', name: 'Mexico', flag: '🇲🇽', region: 'North America', currencyCode: 'MXN'),
  Country(code: 'PA', name: 'Panama', flag: '🇵🇦', region: 'Central America', currencyCode: 'USD'),
  Country(code: 'ZA', name: 'South Africa', flag: '🇿🇦', region: 'Africa', currencyCode: 'ZAR'),
];
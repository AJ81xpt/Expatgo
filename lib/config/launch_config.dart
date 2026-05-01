const Set<String> launchCountryCodes = {
  // Europe
  'PT', 'ES', 'IT', 'GR', 'MT', 'IE', 'GB',
  'DE', 'NL', 'FR', 'SE', 'DK',

  // Global
  'CA', 'AU', 'NZ', 'AE',

  // Lifestyle
  'MX', 'PA', 'ZA',
};

bool isLaunchCountry(String code) {
  return launchCountryCodes.contains(code);
}
class ExpatCity {
  final String name;
  final String summary;
  final String bestFor;
  final String costFeel;
  final String notes;

  const ExpatCity({
    required this.name,
    required this.summary,
    required this.bestFor,
    required this.costFeel,
    required this.notes,
  });
}

final expatCitiesByCountry = {

  // 🇵🇹 PORTUGAL
  'PT': [
    ExpatCity(
      name: 'Lisbon',
      summary: 'Coastal capital with strong expat and remote work scene',
      bestFor: 'Remote workers, startups, lifestyle',
      costFeel: 'Medium-High',
      notes: 'Popular but rising costs and housing pressure',
    ),
    ExpatCity(
      name: 'Porto',
      summary: 'Smaller, charming, and more affordable than Lisbon',
      bestFor: 'Quality of life, slower pace',
      costFeel: 'Medium',
      notes: 'Great balance of cost and lifestyle',
    ),
  ],

  // 🇪🇸 SPAIN
  'ES': [
    ExpatCity(
      name: 'Barcelona',
      summary: 'Vibrant coastal city with strong international appeal',
      bestFor: 'Remote work, lifestyle, startups',
      costFeel: 'Medium-High',
      notes: 'Great lifestyle but busy and tourist-heavy',
    ),
    ExpatCity(
      name: 'Valencia',
      summary: 'Affordable coastal alternative with great climate',
      bestFor: 'Balanced lifestyle, affordability',
      costFeel: 'Medium',
      notes: 'Growing expat scene with lower costs',
    ),
  ],

  // 🇬🇧 UK
  'GB': [
    ExpatCity(
      name: 'London',
      summary: 'Global hub with top-tier career opportunities',
      bestFor: 'Finance, tech, global careers',
      costFeel: 'High',
      notes: 'Very expensive but unmatched opportunities',
    ),
    ExpatCity(
      name: 'Manchester',
      summary: 'Fast-growing northern city with better affordability',
      bestFor: 'Tech, media',
      costFeel: 'Medium',
      notes: 'Good balance of cost and opportunity',
    ),
  ],

  // 🇮🇪 IRELAND
  'IE': [
    ExpatCity(
      name: 'Dublin',
      summary: 'Tech hub with strong international workforce',
      bestFor: 'Tech, finance',
      costFeel: 'High',
      notes: 'Housing shortages can be challenging',
    ),
    ExpatCity(
      name: 'Cork',
      summary: 'Smaller, more relaxed alternative to Dublin',
      bestFor: 'Lifestyle, pharma, tech',
      costFeel: 'Medium',
      notes: 'Good quality of life with less pressure',
    ),
  ],

  // 🇩🇪 GERMANY
  'DE': [
    ExpatCity(
      name: 'Berlin',
      summary: 'International startup capital with strong expat community',
      bestFor: 'Tech, creatives',
      costFeel: 'Medium',
      notes: 'Still relatively affordable for a capital',
    ),
    ExpatCity(
      name: 'Munich',
      summary: 'Wealthy, clean, and highly structured city',
      bestFor: 'Engineering, finance',
      costFeel: 'High',
      notes: 'High salaries but expensive living',
    ),
  ],

  // 🇳🇱 NETHERLANDS
  'NL': [
    ExpatCity(
      name: 'Amsterdam',
      summary: 'Compact, international, and highly livable',
      bestFor: 'Tech, startups',
      costFeel: 'High',
      notes: 'Housing is the main challenge',
    ),
    ExpatCity(
      name: 'Rotterdam',
      summary: 'Modern and more affordable than Amsterdam',
      bestFor: 'Logistics, architecture',
      costFeel: 'Medium',
      notes: 'Less touristy, more local feel',
    ),
  ],

  // 🇫🇷 FRANCE
  'FR': [
    ExpatCity(
      name: 'Paris',
      summary: 'Iconic global city with strong infrastructure',
      bestFor: 'Business, culture',
      costFeel: 'High',
      notes: 'Bureaucracy can be slow',
    ),
    ExpatCity(
      name: 'Lyon',
      summary: 'Balanced lifestyle with strong food culture',
      bestFor: 'Quality of life',
      costFeel: 'Medium',
      notes: 'Excellent alternative to Paris',
    ),
  ],

  // 🇸🇪 SWEDEN
  'SE': [
    ExpatCity(
      name: 'Stockholm',
      summary: 'Tech-forward capital with high quality of life',
      bestFor: 'Tech, startups',
      costFeel: 'High',
      notes: 'Very clean, organized, but expensive',
    ),
    ExpatCity(
      name: 'Gothenburg',
      summary: 'Relaxed coastal city with strong industry',
      bestFor: 'Engineering, lifestyle',
      costFeel: 'Medium',
      notes: 'Less intense than Stockholm',
    ),
  ],

  // 🇩🇰 DENMARK
  'DK': [
    ExpatCity(
      name: 'Copenhagen',
      summary: 'Highly livable city with excellent infrastructure',
      bestFor: 'Work-life balance',
      costFeel: 'High',
      notes: 'Expensive but very high quality of life',
    ),
    ExpatCity(
      name: 'Aarhus',
      summary: 'Smaller city with strong education and culture',
      bestFor: 'Students, families',
      costFeel: 'Medium',
      notes: 'More relaxed pace',
    ),
  ],

  // 🇨🇦 CANADA
  'CA': [
    ExpatCity(
      name: 'Toronto',
      summary: 'Major economic hub with diverse population',
      bestFor: 'Finance, business',
      costFeel: 'High',
      notes: 'Very multicultural but expensive',
    ),
    ExpatCity(
      name: 'Vancouver',
      summary: 'Nature-focused lifestyle with global appeal',
      bestFor: 'Lifestyle',
      costFeel: 'High',
      notes: 'Beautiful but very high housing costs',
    ),
  ],

  // 🇦🇺 AUSTRALIA
  'AU': [
    ExpatCity(
      name: 'Sydney',
      summary: 'Global city with strong salaries and beaches',
      bestFor: 'Finance, lifestyle',
      costFeel: 'High',
      notes: 'Expensive but high quality of life',
    ),
    ExpatCity(
      name: 'Melbourne',
      summary: 'Cultural capital with strong livability',
      bestFor: 'Arts, startups',
      costFeel: 'Medium',
      notes: 'Often ranked highly for quality of life',
    ),
  ],

  // 🇳🇿 NEW ZEALAND
  'NZ': [
    ExpatCity(
      name: 'Auckland',
      summary: 'Main economic hub with coastal lifestyle',
      bestFor: 'General work, lifestyle',
      costFeel: 'High',
      notes: 'Expensive but balanced lifestyle',
    ),
    ExpatCity(
      name: 'Wellington',
      summary: 'Compact capital with creative scene',
      bestFor: 'Government, creatives',
      costFeel: 'Medium',
      notes: 'Windy but vibrant',
    ),
  ],

  // 🇦🇪 UAE
  'AE': [
    ExpatCity(
      name: 'Dubai',
      summary: 'Global expat hub with tax advantages',
      bestFor: 'Finance, business',
      costFeel: 'High',
      notes: 'Fast-paced and highly international',
    ),
    ExpatCity(
      name: 'Abu Dhabi',
      summary: 'More relaxed and family-oriented',
      bestFor: 'Families, stability',
      costFeel: 'High',
      notes: 'Quieter than Dubai',
    ),
  ],

  // 🇲🇽 MEXICO
  'MX': [
    ExpatCity(
      name: 'Mexico City',
      summary: 'Huge cultural hub with strong expat presence',
      bestFor: 'Remote work, culture',
      costFeel: 'Medium',
      notes: 'Vibrant but busy',
    ),
    ExpatCity(
      name: 'Playa del Carmen',
      summary: 'Beach lifestyle with strong digital nomad scene',
      bestFor: 'Remote workers',
      costFeel: 'Medium',
      notes: 'Touristy but easy landing spot',
    ),
  ],

  // 🇵🇦 PANAMA
  'PA': [
    ExpatCity(
      name: 'Panama City',
      summary: 'Modern capital with expat-friendly systems',
      bestFor: 'Finance, relocation ease',
      costFeel: 'Medium',
      notes: 'Strong infrastructure for expats',
    ),
    ExpatCity(
      name: 'Boquete',
      summary: 'Mountain town popular with retirees',
      bestFor: 'Retirement, quiet living',
      costFeel: 'Low-Medium',
      notes: 'Very relaxed lifestyle',
    ),
  ],

  // 🇿🇦 SOUTH AFRICA
  'ZA': [
    ExpatCity(
      name: 'Cape Town',
      summary: 'Lifestyle city with stunning nature',
      bestFor: 'Lifestyle, remote work',
      costFeel: 'Medium',
      notes: 'Beautiful but safety varies by area',
    ),
    ExpatCity(
      name: 'Johannesburg',
      summary: 'Economic hub with strong job market',
      bestFor: 'Business, finance',
      costFeel: 'Medium',
      notes: 'More opportunity, but less scenic',
    ),
  ],
};
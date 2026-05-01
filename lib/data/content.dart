// lib/data/content.dart

class Task {
  final String title;
  final String summary;

  const Task({required this.title, required this.summary});
}

class CostItem {
  final String label;
  final String range;

  const CostItem({required this.label, required this.range});
}

class Place {
  final String name;
  final String note;

  const Place({required this.name, required this.note});
}

class CountryContent {
  final List<Task> checklist;
  final List<CostItem> cost;
  final List<Place> supermarkets;
  final List<Place> languageCourses;
  final List<Place> services;

  const CountryContent({
    required this.checklist,
    required this.cost,
    required this.supermarkets,
    required this.languageCourses,
    required this.services,
  });
}

/// Helper: for countries that don’t have real content yet, we still return
/// a valid structure so the app never crashes.
CountryContent placeholderContent(String countryCode) => CountryContent(
      checklist: const [
        Task(title: 'Coming soon', summary: 'We’ll add a proper checklist shortly.'),
      ],
      cost: const [
        CostItem(label: 'Rent (1-bed, capital)', range: 'Coming soon'),
        CostItem(label: 'Utilities', range: 'Coming soon'),
        CostItem(label: 'Internet', range: 'Coming soon'),
        CostItem(label: 'Groceries', range: 'Coming soon'),
      ],
      supermarkets: const [
        Place(name: 'Coming soon', note: 'We’ll add real supermarket brands.'),
      ],
      languageCourses: const [
        Place(name: 'Coming soon', note: 'We’ll add real schools / links.'),
      ],
      services: const [
        Place(name: 'Coming soon', note: 'We’ll add banks, mobile, etc.'),
      ],
    );

/// Real content for enabled countries goes here.
/// For everything else we fall back to placeholderContent.
final Map<String, CountryContent> contentByCountry = {
  'PT': const CountryContent(
    checklist: [
      Task(title: 'Get a NIF', summary: 'Tax number needed for rentals, banking, utilities.'),
      Task(title: 'Open a bank account', summary: 'Usually needs NIF + proof of address.'),
      Task(title: 'Register residency', summary: 'EU vs non-EU process differs.'),
      Task(title: 'Get NISS', summary: 'Social security number for work and some services.'),
      Task(title: 'Healthcare (SNS)', summary: 'Register at local health center (centro de saúde).'),
      Task(title: 'Driver’s license exchange', summary: 'IMT process depends on origin country.'),
    ],
    cost: [
      CostItem(label: 'Rent (1-bed, Lisbon)', range: '€1,000–€1,800 / month'),
      CostItem(label: 'Utilities', range: '€80–€180 / month'),
      CostItem(label: 'Internet', range: '€30–€45 / month'),
      CostItem(label: 'Groceries', range: '€200–€400 / month'),
    ],
    supermarkets: [
      Place(name: 'Continente', note: 'Large chain, good weekly specials.'),
      Place(name: 'Pingo Doce', note: 'Common city option, solid prices.'),
      Place(name: 'Lidl', note: 'Budget-friendly staples.'),
    ],
    languageCourses: [
      Place(name: 'Universities / language centers', note: 'Check local public university offerings.'),
      Place(name: 'Private language schools', note: 'Look for A1–B2 intensive courses.'),
    ],
    services: [
      Place(name: 'Vodafone / MEO / NOS', note: 'Main mobile + internet providers.'),
      Place(name: 'Millennium / Santander / CGD', note: 'Common bank options.'),
    ],
  ),

  'MT': const CountryContent(
    checklist: [
      Task(title: 'Get residency card', summary: 'EU/non-EU requirements differ.'),
      Task(title: 'Open a bank account', summary: 'Often requires proof of address and ID.'),
      Task(title: 'Register for healthcare', summary: 'Understand public vs private options.'),
    ],
    cost: [
      CostItem(label: 'Rent (1-bed, Valletta/Sliema)', range: '€900–€1,600 / month'),
      CostItem(label: 'Utilities', range: '€80–€160 / month'),
      CostItem(label: 'Internet', range: '€25–€45 / month'),
      CostItem(label: 'Groceries', range: '€220–€450 / month'),
    ],
    supermarkets: [
      Place(name: 'PAVI', note: 'Large supermarket chain.'),
      Place(name: 'Lidl', note: 'Budget-friendly staples.'),
    ],
    languageCourses: [
      Place(name: 'English schools', note: 'Malta has many accredited English schools.'),
    ],
    services: [
      Place(name: 'GO / Melita / Epic', note: 'Main telecom providers.'),
    ],
  ),

  // South Africa – starter content (you can improve later)
  'ZA': const CountryContent(
    checklist: [
      Task(title: 'Bank account', summary: 'Choose major bank, confirm FICA requirements.'),
      Task(title: 'Mobile + data', summary: 'Pick network, set up SIM, confirm coverage.'),
      Task(title: 'Healthcare / medical aid', summary: 'Compare private cover vs public options.'),
      Task(title: 'Driver’s license', summary: 'Check renewal / conversion rules if applicable.'),
    ],
    cost: [
      CostItem(label: 'Rent (1-bed, Cape Town CBD)', range: 'R12,000–R22,000 / month'),
      CostItem(label: 'Utilities', range: 'R800–R2,000 / month'),
      CostItem(label: 'Internet', range: 'R600–R1,200 / month'),
      CostItem(label: 'Groceries', range: 'R2,500–R5,000 / month'),
    ],
    supermarkets: [
      Place(name: 'Checkers', note: 'Common for good selection.'),
      Place(name: 'Pick n Pay', note: 'Widely available.'),
      Place(name: 'Woolworths', note: 'Premium groceries.'),
    ],
    languageCourses: [
      Place(name: 'English / local tutors', note: 'Plenty of options depending on city.'),
    ],
    services: [
      Place(name: 'Vodacom / MTN / Telkom', note: 'Main mobile providers.'),
      Place(name: 'Standard Bank / FNB / ABSA / Nedbank', note: 'Major banks.'),
    ],
  ),
};

/// Convenience getter with fallback
CountryContent contentFor(String code) => contentByCountry[code] ?? placeholderContent(code);
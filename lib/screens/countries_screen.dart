import 'package:flutter/material.dart';

import '../data/countries.dart';
import '../data/country_insights.dart';

class BestCountriesScreen extends StatefulWidget {
  const BestCountriesScreen({super.key});

  @override
  State<BestCountriesScreen> createState() => _BestCountriesScreenState();
}

class _BestCountriesScreenState extends State<BestCountriesScreen> {
  String _category = 'Remote workers';

  static const List<String> _categories = [
    'Remote workers',
    'Low cost',
    'Safety',
    'English speakers',
    'Retirement',
    'Warm weather',
  ];

  static const Map<String, int> _budgetRank = {
    'ZA': 5,
    'MA': 5,
    'MU': 3,
    'KE': 4,
    'PT': 3,
    'ES': 3,
    'IT': 2,
    'GR': 4,
    'MT': 3,
    'GB': 1,
    'NL': 1,
    'DE': 2,
    'FR': 2,
    'IE': 1,
    'GE': 5,
    'AE': 1,
    'QA': 1,
    'OM': 3,
    'US': 1,
    'MX': 5,
    'PA': 4,
    'CA': 1,
    'CR': 3,
    'CO': 5,
    'ID': 5,
    'TH': 5,
    'VN': 5,
    'MY': 4,
    'SG': 1,
    'JP': 2,
    'AU': 1,
    'NZ': 1,
  };

  static const Map<String, List<String>> _tags = {
    'PT': ['remote', 'retire', 'warm'],
    'ES': ['remote', 'retire', 'warm'],
    'IT': ['warm'],
    'GR': ['retire', 'warm'],
    'MT': ['remote', 'retire', 'warm'],
    'GB': ['english'],
    'NL': ['english', 'remote'],
    'DE': [],
    'FR': [],
    'IE': ['english', 'remote'],
    'GE': ['remote', 'lowcost'],
    'ZA': ['warm', 'english', 'lowcost'],
    'MA': ['warm', 'lowcost'],
    'MU': ['warm', 'english', 'retire'],
    'KE': ['english', 'lowcost'],
    'AE': ['english', 'remote', 'warm'],
    'QA': ['english', 'warm'],
    'OM': ['warm', 'retire'],
    'US': ['english'],
    'MX': ['remote', 'retire', 'warm', 'lowcost'],
    'PA': ['retire', 'warm'],
    'CA': ['english'],
    'CR': ['retire', 'warm'],
    'CO': ['remote', 'lowcost', 'warm'],
    'ID': ['remote', 'warm', 'lowcost'],
    'TH': ['remote', 'retire', 'warm', 'lowcost'],
    'VN': ['remote', 'warm', 'lowcost'],
    'MY': ['remote', 'warm'],
    'SG': ['english'],
    'JP': [],
    'AU': ['english'],
    'NZ': ['english'],
  };

  List<_BestCountryResult> _buildResults() {
    final results = <_BestCountryResult>[];

    for (final c in countries) {
      final insight = countryInsightsByCode[c.code];
      int score = 0;
      final reasons = <String>[];
      final tags = _tags[c.code] ?? const <String>[];

      switch (_category) {
        case 'Remote workers':
          if (tags.contains('remote')) {
            score += 25;
            reasons.add('Popular remote-work option');
          }
          if ((insight?.englishFriendliness ?? '') == 'High') {
            score += 15;
            reasons.add('Strong English support');
          }
          if ((_budgetRank[c.code] ?? 0) >= 4) {
            score += 15;
            reasons.add('Better value for money');
          }
          if ((insight?.climateComfort ?? '') == 'High') {
            score += 10;
          }
          break;

        case 'Low cost':
          score += (_budgetRank[c.code] ?? 0) * 15;
          if (tags.contains('lowcost')) {
            score += 20;
            reasons.add('Known for stronger affordability');
          }
          if ((insight?.climateComfort ?? '') == 'High') {
            score += 5;
          }
          reasons.add('More budget-friendly than many alternatives');
          break;

        case 'Safety':
          if ((insight?.safety ?? '') == 'High') {
            score += 35;
            reasons.add('High safety profile');
          } else if ((insight?.safety ?? '') == 'Good' ||
              (insight?.safety ?? '') == 'Medium-High') {
            score += 25;
            reasons.add('Stronger safety profile');
          } else if ((insight?.safety ?? '') == 'Medium') {
            score += 12;
          }
          if ((insight?.healthcare ?? '') == 'Good') {
            score += 10;
          }
          break;

        case 'English speakers':
          if ((insight?.englishFriendliness ?? '') == 'High') {
            score += 35;
            reasons.add('Very English-friendly');
          } else if ((insight?.englishFriendliness ?? '') == 'Medium-High') {
            score += 25;
          } else if ((insight?.englishFriendliness ?? '') == 'Medium') {
            score += 12;
          }
          if (tags.contains('english')) {
            score += 15;
            reasons.add('Easy language transition');
          }
          break;

        case 'Retirement':
          if (tags.contains('retire')) {
            score += 25;
            reasons.add('Popular retirement option');
          }
          if ((_budgetRank[c.code] ?? 0) >= 3) {
            score += 15;
            reasons.add('More manageable cost profile');
          }
          if ((insight?.climateComfort ?? '') == 'High') {
            score += 15;
            reasons.add('Appealing climate');
          }
          if ((insight?.healthcare ?? '') == 'Good') {
            score += 10;
          }
          break;

        case 'Warm weather':
          if (tags.contains('warm')) {
            score += 30;
            reasons.add('Strong warm-weather appeal');
          }
          if ((insight?.climateComfort ?? '') == 'High') {
            score += 20;
            reasons.add('Comfortable climate fit');
          }
          break;
      }

      if (score > 0) {
        results.add(
          _BestCountryResult(
            country: c,
            score: score,
            reason: reasons.isEmpty
                ? 'Good overall fit for this category'
                : reasons.take(2).join(' • '),
          ),
        );
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results.take(10).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _buildResults();
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Best Countries For'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                colors: [
                  scheme.primaryContainer,
                  scheme.secondaryContainer,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Discover great matches 🌍',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Browse countries by what matters most to you.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _category,
            decoration: const InputDecoration(
              labelText: 'Category',
              border: OutlineInputBorder(),
            ),
            items: _categories
                .map(
                  (c) => DropdownMenuItem(
                    value: c,
                    child: Text(c),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              setState(() => _category = value);
            },
          ),
          const SizedBox(height: 16),
          ...results.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;

            final badge = switch (index) {
              0 => 'Top pick',
              1 => 'Strong option',
              2 => 'Great choice',
              _ => 'Worth exploring',
            };

            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.country.flag,
                      style: const TextStyle(fontSize: 30),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.country.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${item.country.region} • $badge',
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                          const SizedBox(height: 8),
                          Text(item.reason),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 58,
                      height: 58,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        '${item.score}',
                        style: TextStyle(
                          color: scheme.primary,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _BestCountryResult {
  final Country country;
  final int score;
  final String reason;

  const _BestCountryResult({
    required this.country,
    required this.score,
    required this.reason,
  });
}
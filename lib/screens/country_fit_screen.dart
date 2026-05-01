import 'package:flutter/material.dart';

import '../data/countries.dart';

class CountryFitScoreScreen extends StatefulWidget {
  const CountryFitScoreScreen({super.key});

  @override
  State<CountryFitScoreScreen> createState() => _CountryFitScoreScreenState();
}

class _CountryFitScoreScreenState extends State<CountryFitScoreScreen> {
  final _budgetController = TextEditingController(text: '1800');

  String _region = 'Any';
  String _climate = 'Warm';
  String _englishNeed = 'High';
  String _safetyPriority = 'High';
  String _lifestyle = 'Balanced';

  List<_FitResult> _results = [];

  static const Map<String, int> _budgetThresholds = {
    'ZA': 1000,
    'MA': 950,
    'MU': 1500,
    'KE': 1100,
    'PT': 1500,
    'ES': 1500,
    'IT': 1650,
    'GR': 1100,
    'MT': 1450,
    'GB': 2200,
    'AE': 2400,
    'QA': 2300,
    'OM': 1400,
    'US': 2300,
    'MX': 1100,
    'PA': 1250,
  };

  static const Map<String, Map<String, String>> _traits = {
    'ZA': {
      'climate': 'Warm',
      'english': 'High',
      'safety': 'Mixed',
      'lifestyle': 'Balanced',
    },
    'MA': {
      'climate': 'Warm',
      'english': 'Medium',
      'safety': 'Medium',
      'lifestyle': 'Balanced',
    },
    'MU': {
      'climate': 'Warm',
      'english': 'High',
      'safety': 'High',
      'lifestyle': 'Relaxed',
    },
    'KE': {
      'climate': 'Warm',
      'english': 'High',
      'safety': 'Medium',
      'lifestyle': 'Balanced',
    },
    'PT': {
      'climate': 'Mild',
      'english': 'Medium-High',
      'safety': 'High',
      'lifestyle': 'Balanced',
    },
    'ES': {
      'climate': 'Warm',
      'english': 'Medium',
      'safety': 'High',
      'lifestyle': 'Balanced',
    },
    'IT': {
      'climate': 'Warm',
      'english': 'Medium',
      'safety': 'Medium',
      'lifestyle': 'Big City',
    },
    'GR': {
      'climate': 'Warm',
      'english': 'Medium',
      'safety': 'Medium',
      'lifestyle': 'Relaxed',
    },
    'MT': {
      'climate': 'Warm',
      'english': 'High',
      'safety': 'High',
      'lifestyle': 'Relaxed',
    },
    'GB': {
      'climate': 'Cool',
      'english': 'High',
      'safety': 'High',
      'lifestyle': 'Big City',
    },
    'AE': {
      'climate': 'Warm',
      'english': 'High',
      'safety': 'High',
      'lifestyle': 'Big City',
    },
    'QA': {
      'climate': 'Warm',
      'english': 'High',
      'safety': 'High',
      'lifestyle': 'Big City',
    },
    'OM': {
      'climate': 'Warm',
      'english': 'Medium',
      'safety': 'High',
      'lifestyle': 'Relaxed',
    },
    'US': {
      'climate': 'Mild',
      'english': 'High',
      'safety': 'Medium',
      'lifestyle': 'Big City',
    },
    'MX': {
      'climate': 'Warm',
      'english': 'Medium',
      'safety': 'Medium',
      'lifestyle': 'Balanced',
    },
    'PA': {
      'climate': 'Warm',
      'english': 'Medium',
      'safety': 'Medium',
      'lifestyle': 'Relaxed',
    },
  };

  @override
  void dispose() {
    _budgetController.dispose();
    super.dispose();
  }

  void _calculateFit() {
    final budget = double.tryParse(_budgetController.text.trim()) ?? 0;
    final results = <_FitResult>[];

    for (final country in countries) {
      int score = 50;
      final reasons = <String>[];

      final threshold = _budgetThresholds[country.code] ?? 1500;
      final traits = _traits[country.code] ?? {};

      if (budget >= threshold) {
        score += 15;
        reasons.add('Budget fits well');
      } else if (budget >= threshold * 0.85) {
        score += 7;
        reasons.add('Budget could work carefully');
      } else {
        score -= 12;
        reasons.add('Budget may feel tight');
      }

      if (_region != 'Any') {
        if (country.region == _region) {
          score += 12;
          reasons.add('Matches your preferred region');
        } else {
          score -= 4;
        }
      }

      if (traits['climate'] == _climate) {
        score += 10;
        reasons.add('Climate fits your preference');
      } else if (_climate == 'Warm' && traits['climate'] == 'Mild') {
        score += 4;
      }

      if (_englishNeed == 'High') {
        if (traits['english'] == 'High') {
          score += 10;
          reasons.add('Strong English fit');
        } else if (traits['english'] == 'Medium') {
          score += 3;
        } else {
          score -= 6;
        }
      } else if (_englishNeed == 'Medium') {
        if (traits['english'] == 'High' || traits['english'] == 'Medium') {
          score += 6;
        }
      }

      if (_safetyPriority == 'High') {
        if (traits['safety'] == 'High') {
          score += 10;
          reasons.add('Safety aligns with your priority');
        } else if (traits['safety'] == 'Medium') {
          score += 3;
        } else {
          score -= 8;
        }
      } else if (_safetyPriority == 'Medium') {
        if (traits['safety'] == 'High' || traits['safety'] == 'Medium') {
          score += 5;
        }
      }

      if (traits['lifestyle'] == _lifestyle) {
        score += 10;
        reasons.add('Lifestyle match');
      } else if (_lifestyle == 'Balanced' && traits['lifestyle'] == 'Relaxed') {
        score += 4;
      }

      if (country.code == 'PT' || country.code == 'ES' || country.code == 'MT') {
        score += 2;
      }

      score = score.clamp(0, 100);

      results.add(
        _FitResult(
          countryName: country.name,
          flag: country.flag,
          region: country.region,
          score: score,
          summary: reasons.take(3).join(' • '),
        ),
      );
    }

    results.sort((a, b) => b.score.compareTo(a.score));

    setState(() {
      _results = results;
    });
  }

  String _bandLabel(int score) {
    if (score >= 85) return 'Excellent fit';
    if (score >= 70) return 'Strong fit';
    if (score >= 55) return 'Possible fit';
    return 'Lower fit';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Country Fit Score'),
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
                  'Find your best-fit countries 🎯',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Score countries based on budget, region, climate, safety, English comfort, and lifestyle.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _budgetController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Monthly budget',
                      hintText: 'e.g. 1800',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _region,
                    decoration: const InputDecoration(
                      labelText: 'Preferred region',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Any', child: Text('Any')),
                      DropdownMenuItem(value: 'Africa', child: Text('Africa')),
                      DropdownMenuItem(value: 'Americas', child: Text('Americas')),
                      DropdownMenuItem(value: 'Europe', child: Text('Europe')),
                      DropdownMenuItem(value: 'Middle East', child: Text('Middle East')),
                    ],
                    onChanged: (v) => setState(() => _region = v ?? 'Any'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _climate,
                    decoration: const InputDecoration(
                      labelText: 'Climate',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Warm', child: Text('Warm')),
                      DropdownMenuItem(value: 'Mild', child: Text('Mild')),
                      DropdownMenuItem(value: 'Cool', child: Text('Cool')),
                    ],
                    onChanged: (v) => setState(() => _climate = v ?? 'Warm'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _englishNeed,
                    decoration: const InputDecoration(
                      labelText: 'English support need',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'High', child: Text('High')),
                      DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                      DropdownMenuItem(value: 'Low', child: Text('Low')),
                    ],
                    onChanged: (v) => setState(() => _englishNeed = v ?? 'High'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _safetyPriority,
                    decoration: const InputDecoration(
                      labelText: 'Safety priority',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'High', child: Text('High')),
                      DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                      DropdownMenuItem(value: 'Low', child: Text('Low')),
                    ],
                    onChanged: (v) => setState(() => _safetyPriority = v ?? 'High'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _lifestyle,
                    decoration: const InputDecoration(
                      labelText: 'Lifestyle',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Balanced', child: Text('Balanced')),
                      DropdownMenuItem(value: 'Big City', child: Text('Big City')),
                      DropdownMenuItem(value: 'Relaxed', child: Text('Relaxed')),
                    ],
                    onChanged: (v) => setState(() => _lifestyle = v ?? 'Balanced'),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _calculateFit,
                      icon: const Icon(Icons.analytics_outlined),
                      label: const Text('Calculate fit scores'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_results.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Top matches',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 10),
            ..._results.take(5).map((r) {
              return Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r.flag,
                        style: const TextStyle(fontSize: 30),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.countryName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 17,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${r.region} • ${_bandLabel(r.score)}',
                              style: TextStyle(color: Colors.grey[700]),
                            ),
                            const SizedBox(height: 8),
                            Text(r.summary),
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
                          '${r.score}',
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
        ],
      ),
    );
  }
}

class _FitResult {
  final String countryName;
  final String flag;
  final String region;
  final int score;
  final String summary;

  const _FitResult({
    required this.countryName,
    required this.flag,
    required this.region,
    required this.score,
    required this.summary,
  });
}
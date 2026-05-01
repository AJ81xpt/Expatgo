import 'package:flutter/material.dart';

class MoveQuizScreen extends StatefulWidget {
  const MoveQuizScreen({super.key});

  @override
  State<MoveQuizScreen> createState() => _MoveQuizScreenState();
}

class _MoveQuizScreenState extends State<MoveQuizScreen> {
  String _budget = 'Medium';
  String _climate = 'Warm';
  String _region = 'Any';
  String _lifestyle = 'Balanced';
  String _pace = 'Balanced';

  List<_QuizResult> _results = [];

  void _runQuiz() {
    final results = <_QuizResult>[
      _QuizResult(
        country: 'Portugal',
        flag: '🇵🇹',
        reason: 'Great lifestyle balance, strong expat appeal, and solid infrastructure.',
      ),
      _QuizResult(
        country: 'Spain',
        flag: '🇪🇸',
        reason: 'Warm climate, strong lifestyle, and excellent city/coastal options.',
      ),
      _QuizResult(
        country: 'Italy',
        flag: '🇮🇹',
        reason: 'Rich culture and lifestyle, especially good if you want city life and character.',
      ),
      _QuizResult(
        country: 'Greece',
        flag: '🇬🇷',
        reason: 'Sunny lifestyle with relatively good value in Europe.',
      ),
      _QuizResult(
        country: 'Malta',
        flag: '🇲🇹',
        reason: 'Compact island living, sunny climate, and English-friendly environment.',
      ),
      _QuizResult(
        country: 'United Kingdom',
        flag: '🇬🇧',
        reason: 'Strong infrastructure and city options, but usually needs a higher budget.',
      ),
      _QuizResult(
        country: 'South Africa',
        flag: '🇿🇦',
        reason: 'Excellent value with appealing lifestyle in the right cities.',
      ),
      _QuizResult(
        country: 'Morocco',
        flag: '🇲🇦',
        reason: 'Warm climate, strong character, and relatively good affordability.',
      ),
      _QuizResult(
        country: 'Mauritius',
        flag: '🇲🇺',
        reason: 'Island lifestyle and expat appeal, especially for a calm coastal life.',
      ),
      _QuizResult(
        country: 'Kenya',
        flag: '🇰🇪',
        reason: 'Good regional hub with strong expat community in key cities.',
      ),
      _QuizResult(
        country: 'United States',
        flag: '🇺🇸',
        reason: 'Wide variety of lifestyle choices, but cost depends heavily on city.',
      ),
      _QuizResult(
        country: 'Mexico',
        flag: '🇲🇽',
        reason: 'Very strong value and climate appeal, especially for expats and remote workers.',
      ),
      _QuizResult(
        country: 'Panama',
        flag: '🇵🇦',
        reason: 'Popular expat destination with warm weather and decent value.',
      ),
      _QuizResult(
        country: 'United Arab Emirates',
        flag: '🇦🇪',
        reason: 'High convenience and expat infrastructure, especially if you have a stronger budget.',
      ),
      _QuizResult(
        country: 'Qatar',
        flag: '🇶🇦',
        reason: 'Modern infrastructure and expat-friendly lifestyle, but budget matters.',
      ),
      _QuizResult(
        country: 'Oman',
        flag: '🇴🇲',
        reason: 'Calmer Middle East option with a more relaxed pace of life.',
      ),
    ];

    for (final r in results) {
      r.score = _baseScoreForBudget(r.country);

      if (_climate == 'Warm') {
        if ([
          'Portugal',
          'Spain',
          'Italy',
          'Greece',
          'Malta',
          'South Africa',
          'Morocco',
          'Mauritius',
          'Kenya',
          'Mexico',
          'Panama',
          'United Arab Emirates',
          'Qatar',
          'Oman',
        ].contains(r.country)) {
          r.score += 3;
        }
      } else if (_climate == 'Mild') {
        if ([
          'Portugal',
          'Spain',
          'Italy',
          'United Kingdom',
          'South Africa',
        ].contains(r.country)) {
          r.score += 2;
        }
      } else if (_climate == 'Cool') {
        if ([
          'United Kingdom',
        ].contains(r.country)) {
          r.score += 3;
        }
      }

      if (_region == 'Europe') {
        if ([
          'Portugal',
          'Spain',
          'Italy',
          'Greece',
          'Malta',
          'United Kingdom',
        ].contains(r.country)) {
          r.score += 4;
        }
      } else if (_region == 'Africa') {
        if ([
          'South Africa',
          'Morocco',
          'Mauritius',
          'Kenya',
        ].contains(r.country)) {
          r.score += 4;
        }
      } else if (_region == 'Americas') {
        if ([
          'United States',
          'Mexico',
          'Panama',
        ].contains(r.country)) {
          r.score += 4;
        }
      } else if (_region == 'Middle East') {
        if ([
          'United Arab Emirates',
          'Qatar',
          'Oman',
        ].contains(r.country)) {
          r.score += 4;
        }
      }

      if (_lifestyle == 'Coastal') {
        if ([
          'Portugal',
          'Spain',
          'Greece',
          'Malta',
          'South Africa',
          'Mauritius',
          'Mexico',
          'Panama',
          'Oman',
          'Morocco',
        ].contains(r.country)) {
          r.score += 3;
        }
      } else if (_lifestyle == 'Big City') {
        if ([
          'Italy',
          'Spain',
          'Portugal',
          'United Kingdom',
          'United States',
          'United Arab Emirates',
          'Qatar',
          'South Africa',
          'Mexico',
          'Kenya',
        ].contains(r.country)) {
          r.score += 3;
        }
      } else if (_lifestyle == 'Quiet') {
        if ([
          'Mauritius',
          'Oman',
          'Panama',
          'Malta',
          'Greece',
        ].contains(r.country)) {
          r.score += 3;
        }
      }

      if (_pace == 'Fast') {
        if ([
          'United Kingdom',
          'United States',
          'United Arab Emirates',
          'Qatar',
          'Italy',
          'Spain',
          'South Africa',
        ].contains(r.country)) {
          r.score += 2;
        }
      } else if (_pace == 'Relaxed') {
        if ([
          'Portugal',
          'Greece',
          'Malta',
          'Mauritius',
          'Panama',
          'Oman',
          'Morocco',
        ].contains(r.country)) {
          r.score += 2;
        }
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));

    setState(() {
      _results = results.take(3).toList();
    });
  }

  int _baseScoreForBudget(String country) {
    switch (_budget) {
      case 'Low':
        if ([
          'Greece',
          'South Africa',
          'Morocco',
          'Mexico',
          'Panama',
          'Kenya',
          'Oman',
        ].contains(country)) {
          return 8;
        }
        if ([
          'Portugal',
          'Spain',
          'Malta',
          'Mauritius',
        ].contains(country)) {
          return 6;
        }
        return 3;

      case 'Medium':
        if ([
          'Portugal',
          'Spain',
          'Italy',
          'Greece',
          'Malta',
          'South Africa',
          'Mexico',
          'Panama',
          'Morocco',
          'Mauritius',
          'Kenya',
          'Oman',
        ].contains(country)) {
          return 8;
        }
        if ([
          'United Kingdom',
          'United States',
          'United Arab Emirates',
          'Qatar',
        ].contains(country)) {
          return 5;
        }
        return 6;

      case 'High':
        if ([
          'United Arab Emirates',
          'Qatar',
          'United Kingdom',
          'United States',
          'Malta',
          'Italy',
          'Spain',
          'Portugal',
        ].contains(country)) {
          return 8;
        }
        return 6;

      default:
        return 5;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Where Should I Move?'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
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
                  'Relocation quiz ✨',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Answer a few questions and get your top country matches.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _budget,
                    decoration: const InputDecoration(
                      labelText: 'Budget',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Low', child: Text('Low')),
                      DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                      DropdownMenuItem(value: 'High', child: Text('High')),
                    ],
                    onChanged: (v) => setState(() => _budget = v ?? 'Medium'),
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
                    value: _region,
                    decoration: const InputDecoration(
                      labelText: 'Preferred region',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Any', child: Text('Any')),
                      DropdownMenuItem(value: 'Europe', child: Text('Europe')),
                      DropdownMenuItem(value: 'Africa', child: Text('Africa')),
                      DropdownMenuItem(value: 'Americas', child: Text('Americas')),
                      DropdownMenuItem(value: 'Middle East', child: Text('Middle East')),
                    ],
                    onChanged: (v) => setState(() => _region = v ?? 'Any'),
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
                      DropdownMenuItem(value: 'Coastal', child: Text('Coastal')),
                      DropdownMenuItem(value: 'Big City', child: Text('Big City')),
                      DropdownMenuItem(value: 'Quiet', child: Text('Quiet')),
                    ],
                    onChanged: (v) => setState(() => _lifestyle = v ?? 'Balanced'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _pace,
                    decoration: const InputDecoration(
                      labelText: 'Preferred pace',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Balanced', child: Text('Balanced')),
                      DropdownMenuItem(value: 'Fast', child: Text('Fast')),
                      DropdownMenuItem(value: 'Relaxed', child: Text('Relaxed')),
                    ],
                    onChanged: (v) => setState(() => _pace = v ?? 'Balanced'),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _runQuiz,
                      icon: const Icon(Icons.travel_explore),
                      label: const Text('See my best matches'),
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
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            ..._results.asMap().entries.map((entry) {
              final index = entry.key;
              final result = entry.value;

              final badge = switch (index) {
                0 => 'Best match',
                1 => 'Great option',
                _ => 'Worth considering',
              };

              return Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: Text(
                    result.flag,
                    style: const TextStyle(fontSize: 30),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          result.country,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          badge,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: scheme.primary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(result.reason),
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

class _QuizResult {
  final String country;
  final String flag;
  final String reason;
  int score;

  _QuizResult({
    required this.country,
    required this.flag,
    required this.reason,
    this.score = 0,
  });
}
          
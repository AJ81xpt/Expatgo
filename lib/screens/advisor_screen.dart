import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/countries.dart';
import '../data/country_insights.dart';

class AdvisorScreen extends StatefulWidget {
  const AdvisorScreen({super.key});

  @override
  State<AdvisorScreen> createState() => _AdvisorScreenState();
}

class _AdvisorScreenState extends State<AdvisorScreen> {
  String _budget = 'Mid';
  String _climate = 'Warm';
  String _englishNeed = 'High';
  String _safetyPriority = 'High';
  String _region = 'Anywhere';
  String _lifestyle = 'Balanced';

  List<_AdvisorResult> _results = [];

  static const List<String> _budgetOptions = [
    'Low',
    'Mid',
    'High',
  ];

  static const List<String> _climateOptions = [
    'Warm',
    'Mild',
    'Cool',
    'Flexible',
  ];

  static const List<String> _priorityOptions = [
    'High',
    'Medium',
    'Low',
  ];

  static const List<String> _regionOptions = [
    'Anywhere',
    'Africa',
    'Americas',
    'Europe',
    'Middle East',
    'Asia',
    'Oceania',
  ];

  static const List<String> _lifestyleOptions = [
    'Balanced',
    'Big City',
    'Relaxed',
  ];

  // 0 = expensive, 3 = affordable
  static const Map<String, int> _budgetRank = {
    'ZA': 3,
    'MA': 3,
    'MU': 2,
    'KE': 3,
    'PT': 2,
    'ES': 2,
    'IT': 1,
    'GR': 3,
    'MT': 2,
    'GB': 0,
    'NL': 0,
    'DE': 1,
    'FR': 1,
    'IE': 0,
    'GE': 3,
    'AE': 0,
    'QA': 0,
    'OM': 2,
    'US': 0,
    'MX': 3,
    'PA': 3,
    'CA': 0,
    'CR': 2,
    'CO': 3,
    'ID': 3,
    'TH': 3,
    'VN': 3,
    'MY': 2,
    'SG': 0,
    'JP': 1,
    'AU': 0,
    'NZ': 0,
  };

  static const Map<String, String> _climateMap = {
    'ZA': 'Warm',
    'MA': 'Warm',
    'MU': 'Warm',
    'KE': 'Warm',
    'PT': 'Mild',
    'ES': 'Warm',
    'IT': 'Warm',
    'GR': 'Warm',
    'MT': 'Warm',
    'GB': 'Cool',
    'NL': 'Cool',
    'DE': 'Cool',
    'FR': 'Mild',
    'IE': 'Cool',
    'GE': 'Mild',
    'AE': 'Warm',
    'QA': 'Warm',
    'OM': 'Warm',
    'US': 'Mild',
    'MX': 'Warm',
    'PA': 'Warm',
    'CA': 'Cool',
    'CR': 'Warm',
    'CO': 'Mild',
    'ID': 'Warm',
    'TH': 'Warm',
    'VN': 'Warm',
    'MY': 'Warm',
    'SG': 'Warm',
    'JP': 'Mild',
    'AU': 'Warm',
    'NZ': 'Mild',
  };

  static const Map<String, String> _lifestyleMap = {
    'ZA': 'Balanced',
    'MA': 'Balanced',
    'MU': 'Relaxed',
    'KE': 'Balanced',
    'PT': 'Balanced',
    'ES': 'Balanced',
    'IT': 'Big City',
    'GR': 'Relaxed',
    'MT': 'Relaxed',
    'GB': 'Big City',
    'NL': 'Big City',
    'DE': 'Big City',
    'FR': 'Big City',
    'IE': 'Balanced',
    'GE': 'Balanced',
    'AE': 'Big City',
    'QA': 'Big City',
    'OM': 'Relaxed',
    'US': 'Big City',
    'MX': 'Balanced',
    'PA': 'Relaxed',
    'CA': 'Balanced',
    'CR': 'Relaxed',
    'CO': 'Balanced',
    'ID': 'Relaxed',
    'TH': 'Relaxed',
    'VN': 'Balanced',
    'MY': 'Balanced',
    'SG': 'Big City',
    'JP': 'Big City',
    'AU': 'Balanced',
    'NZ': 'Relaxed',
  };

  @override
  void initState() {
    super.initState();
    _runAdvisor();
  }

  int _englishRank(String value) {
    switch (value) {
      case 'High':
        return 4;
      case 'Medium-High':
        return 3;
      case 'Medium':
        return 2;
      case 'Medium-Low':
        return 1;
      default:
        return 0;
    }
  }

  int _safetyRank(String value) {
    switch (value) {
      case 'High':
        return 4;
      case 'Good':
      case 'Medium-High':
        return 3;
      case 'Medium-Good':
        return 2;
      case 'Medium':
        return 1;
      default:
        return 0; // Mixed / unknown
    }
  }

  int _matchClimate(String countryClimate) {
    if (_climate == 'Flexible') return 2;
    if (_climate == countryClimate) return 8;
    if ((_climate == 'Warm' && countryClimate == 'Mild') ||
        (_climate == 'Mild' && countryClimate == 'Warm') ||
        (_climate == 'Mild' && countryClimate == 'Cool')) {
      return 3;
    }
    return -4;
  }

  int _matchBudget(String code) {
    final rank = _budgetRank[code] ?? 1;

    switch (_budget) {
      case 'Low':
        if (rank == 3) return 16;
        if (rank == 2) return 8;
        if (rank == 1) return -4;
        return -12;
      case 'Mid':
        if (rank == 3) return 10;
        if (rank == 2) return 12;
        if (rank == 1) return 4;
        return -6;
      case 'High':
        if (rank == 0) return 8;
        if (rank == 1) return 7;
        return 5;
      default:
        return 0;
    }
  }

  int _matchEnglish(String english) {
    final rank = _englishRank(english);

    switch (_englishNeed) {
      case 'High':
        if (rank >= 4) return 18;
        if (rank == 3) return 8;
        if (rank == 2) return -2;
        return -14;
      case 'Medium':
        if (rank >= 4) return 10;
        if (rank == 3) return 8;
        if (rank == 2) return 4;
        if (rank == 1) return -2;
        return -6;
      case 'Low':
        return 2;
      default:
        return 0;
    }
  }

  int _matchSafety(String safety) {
    final rank = _safetyRank(safety);

    switch (_safetyPriority) {
      case 'High':
        if (rank >= 4) return 16;
        if (rank == 3) return 10;
        if (rank == 2) return 3;
        if (rank == 1) return -4;
        return -14;
      case 'Medium':
        if (rank >= 3) return 10;
        if (rank == 2) return 6;
        if (rank == 1) return 1;
        return -6;
      case 'Low':
        return 2;
      default:
        return 0;
    }
  }

  int _matchLifestyle(String lifestyle) {
    if (lifestyle == _lifestyle) return 8;
    if (_lifestyle == 'Balanced') return 3;
    return -3;
  }

  bool _hardFail(String code, CountryInsight insight) {
    if (_englishNeed == 'High' && _englishRank(insight.englishFriendliness) <= 1) {
      return true;
    }
    if (_safetyPriority == 'High' && _safetyRank(insight.safety) == 0) {
      return true;
    }
    if (_budget == 'Low' && (_budgetRank[code] ?? 1) == 0) {
      return true;
    }
    return false;
  }

  void _runAdvisor() {
    final results = <_AdvisorResult>[];

    for (final country in countries) {
      final insight = countryInsightsByCode[country.code];
      if (insight == null) continue;

      int score = 50;
      final reasons = <String>[];
      final warnings = <String>[];

      if (_region != 'Anywhere') {
        if (country.region == _region) {
          score += 10;
          reasons.add('Matches your preferred region');
        } else {
          score -= 6;
        }
      }

      final budgetDelta = _matchBudget(country.code);
      score += budgetDelta;
      if (budgetDelta >= 10) {
        reasons.add('Budget fit looks strong');
      } else if (budgetDelta < 0) {
        warnings.add('Budget may feel stretched');
      }

      final climate = _climateMap[country.code] ?? 'Mild';
      final climateDelta = _matchClimate(climate);
      score += climateDelta;
      if (climateDelta >= 8) {
        reasons.add('Climate matches well');
      } else if (climateDelta < 0) {
        warnings.add('Climate may not suit you');
      }

      final englishDelta = _matchEnglish(insight.englishFriendliness);
      score += englishDelta;
      if (englishDelta >= 10) {
        reasons.add('English support is strong');
      } else if (englishDelta < 0) {
        warnings.add('English support may be limited');
      }

      final safetyDelta = _matchSafety(insight.safety);
      score += safetyDelta;
      if (safetyDelta >= 10) {
        reasons.add('Safety aligns well');
      } else if (safetyDelta < 0) {
        warnings.add('Safety may be a concern');
      }

      final lifestyle = _lifestyleMap[country.code] ?? 'Balanced';
      final lifestyleDelta = _matchLifestyle(lifestyle);
      score += lifestyleDelta;
      if (lifestyleDelta >= 8) {
        reasons.add('Lifestyle match feels strong');
      }

      if (insight.healthcare == 'Good') {
        score += 4;
      } else if (insight.healthcare == 'Mixed') {
        score -= 1;
      }

      if (_hardFail(country.code, insight)) {
        score -= 18;
        warnings.add('One of your key requirements is a weak fit');
      }

      score = score.clamp(0, 100);

      final summaryParts = <String>[
        ...reasons.take(2),
        ...warnings.take(1),
      ];

      results.add(
        _AdvisorResult(
          country: country,
          score: score,
          summary: summaryParts.isEmpty
              ? 'Mixed fit — review details carefully'
              : summaryParts.join(' • '),
        ),
      );
    }

    results.sort((a, b) => b.score.compareTo(a.score));

    setState(() {
      _results = results.take(8).toList();
    });
  }

  String _scoreLabel(int score) {
    if (score >= 85) return 'Excellent match';
    if (score >= 70) return 'Strong match';
    if (score >= 55) return 'Possible match';
    return 'Lower match';
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Relocation Advisor'),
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
                  'Smart country suggestions ✨',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tell Expatgo what matters most and get stricter, more realistic country matches.',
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
                  DropdownButtonFormField<String>(
                    value: _budget,
                    decoration: const InputDecoration(
                      labelText: 'Budget level',
                      border: OutlineInputBorder(),
                    ),
                    items: _budgetOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      setState(() => _budget = v ?? 'Mid');
                      _runAdvisor();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _climate,
                    decoration: const InputDecoration(
                      labelText: 'Climate preference',
                      border: OutlineInputBorder(),
                    ),
                    items: _climateOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      setState(() => _climate = v ?? 'Warm');
                      _runAdvisor();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _englishNeed,
                    decoration: const InputDecoration(
                      labelText: 'English support need',
                      border: OutlineInputBorder(),
                    ),
                    items: _priorityOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      setState(() => _englishNeed = v ?? 'High');
                      _runAdvisor();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _safetyPriority,
                    decoration: const InputDecoration(
                      labelText: 'Safety priority',
                      border: OutlineInputBorder(),
                    ),
                    items: _priorityOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      setState(() => _safetyPriority = v ?? 'High');
                      _runAdvisor();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _region,
                    decoration: const InputDecoration(
                      labelText: 'Region',
                      border: OutlineInputBorder(),
                    ),
                    items: _regionOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      setState(() => _region = v ?? 'Anywhere');
                      _runAdvisor();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _lifestyle,
                    decoration: const InputDecoration(
                      labelText: 'Lifestyle',
                      border: OutlineInputBorder(),
                    ),
                    items: _lifestyleOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      setState(() => _lifestyle = v ?? 'Balanced');
                      _runAdvisor();
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Top suggestions',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          ..._results.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isSelected = app.selectedCountry.code == item.country.code;
            final isSaved = app.isCountrySaved(item.country.code);

            final badge = switch (index) {
              0 => 'Best match',
              1 => 'Strong option',
              2 => 'Great option',
              _ => 'Worth exploring',
            };

            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected ? scheme.primary : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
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
                                '${item.country.region} • $badge • ${_scoreLabel(item.score)}',
                                style: TextStyle(color: Colors.grey[700]),
                              ),
                              const SizedBox(height: 8),
                              Text(item.summary),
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
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              context.read<AppState>().setCountry(item.country);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${item.country.name} set as selected country',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.flag_outlined),
                            label: const Text('Select'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () {
                              context
                                  .read<AppState>()
                                  .toggleSavedCountry(item.country.code);
                            },
                            icon: Icon(
                              isSaved ? Icons.star : Icons.star_border,
                            ),
                            label: Text(isSaved ? 'Saved' : 'Save'),
                          ),
                        ),
                      ],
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

class _AdvisorResult {
  final Country country;
  final int score;
  final String summary;

  const _AdvisorResult({
    required this.country,
    required this.score,
    required this.summary,
  });
}
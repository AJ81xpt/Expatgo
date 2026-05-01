import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../config/launch_config.dart';
import '../data/countries.dart';
import '../data/country_insights.dart';
import '../data/country_scoring.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String _query = '';
  String _sortMode = 'Best Overall';
  bool _swipeMode = true;
  int _swipeIndex = 0;

  static const List<String> _sortOptions = [
    'Best Overall',
    'Safety',
    'Cost',
    'English',
    'Climate',
  ];

  List<Country> _filteredCountries() {
    final q = _query.trim().toLowerCase();

    final filtered = countries.where((country) {
      final insight = countryInsightsByCode[country.code];

      return q.isEmpty ||
          country.name.toLowerCase().contains(q) ||
          country.region.toLowerCase().contains(q) ||
          country.currencyCode.toLowerCase().contains(q) ||
          country.code.toLowerCase().contains(q) ||
          (insight?.bestFor.toLowerCase().contains(q) ?? false);
    }).toList();

    filtered.sort((a, b) => _compareCountries(a, b));
    return filtered;
  }

  int _compareCountries(Country a, Country b) {
    final insightA = countryInsightsByCode[a.code];
    final insightB = countryInsightsByCode[b.code];

    switch (_sortMode) {
      case 'Safety':
        return scoreSafety(insightB?.safety ?? '')
            .compareTo(scoreSafety(insightA?.safety ?? ''));
      case 'Cost':
        return scoreCost(b.code).compareTo(scoreCost(a.code));
      case 'English':
        return scoreEnglish(insightB?.englishFriendliness ?? '')
            .compareTo(scoreEnglish(insightA?.englishFriendliness ?? ''));
      case 'Climate':
        return scoreClimate(insightB?.climateComfort ?? '')
            .compareTo(scoreClimate(insightA?.climateComfort ?? ''));
      default:
        return countryExpatScore(b.code).compareTo(countryExpatScore(a.code));
    }
  }

  void _nextSwipe(List<Country> items) {
    if (items.isEmpty) return;
    setState(() {
      _swipeIndex = (_swipeIndex + 1) % items.length;
    });
  }

  void _previousSwipe(List<Country> items) {
    if (items.isEmpty) return;
    setState(() {
      _swipeIndex = (_swipeIndex - 1 + items.length) % items.length;
    });
  }

  String _costLabel(String code) {
    final value = scoreCost(code);
    if (value >= 16) return 'Lower cost';
    if (value >= 10) return 'Medium cost';
    return 'Higher cost';
  }

  String _realityCheckText(Country country) {
    final insight = countryInsightsByCode[country.code];
    if (insight == null) {
      return 'Research neighborhoods, costs, and visa details before deciding.';
    }

    final warnings = <String>[];

    if (scoreSafety(insight.safety) <= 8) {
      warnings.add('safety needs closer checking');
    }
    if (scoreEnglish(insight.englishFriendliness) <= 6) {
      warnings.add('language barrier possible');
    }
    if (scoreCost(country.code) <= 8) {
      warnings.add('cost may feel higher than expected');
    }

    if (warnings.isEmpty) {
      return 'Looks balanced overall, but still check housing, admin, and visa realities.';
    }

    return 'Reality check: ${warnings.join(' • ')}.';
  }

  String _coverageText(String code) {
    return isLaunchCountry(code)
        ? 'Fully supported'
        : 'Detailed toolkit is limited';
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final filtered = _filteredCountries();
    final textTheme = Theme.of(context).textTheme;

    if (_swipeIndex >= filtered.length && filtered.isNotEmpty) {
      _swipeIndex = 0;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Discover countries',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Explore destinations, shortlist favourites, and find your best fit.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                ChoiceChip(
                  label: const Text('Swipe'),
                  selected: _swipeMode,
                  onSelected: (_) => setState(() => _swipeMode = true),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('List'),
                  selected: !_swipeMode,
                  onSelected: (_) => setState(() => _swipeMode = false),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search countries...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                  _swipeIndex = 0;
                });
              },
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _sortOptions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final option = _sortOptions[index];

                  return ChoiceChip(
                    label: Text(option),
                    selected: _sortMode == option,
                    onSelected: (_) {
                      setState(() {
                        _sortMode = option;
                        _swipeIndex = 0;
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('No countries found'))
                  : _swipeMode
                      ? _buildSwipeMode(context, app, filtered)
                      : _buildListMode(context, app, filtered),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwipeMode(
    BuildContext context,
    AppState app,
    List<Country> filtered,
  ) {
    final country = filtered[_swipeIndex];
    final insight = countryInsightsByCode[country.code];
    final isSaved = app.isCountrySaved(country.code);
    final isSelected = app.selectedCountry.code == country.code;
    final score = countryExpatScore(country.code);
    final scheme = Theme.of(context).colorScheme;
    final hasFullToolkit = isLaunchCountry(country.code);

    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            onHorizontalDragEnd: (details) {
              if (details.primaryVelocity == null) return;
              if (details.primaryVelocity! < 0) {
                _nextSwipe(filtered);
              } else if (details.primaryVelocity! > 0) {
                _previousSwipe(filtered);
              }
            },
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Container(
                key: ValueKey(country.code),
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors: [
                      scheme.primaryContainer,
                      scheme.secondaryContainer,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          country.flag,
                          style: const TextStyle(fontSize: 64),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Text(
                          country.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Center(
                        child: Text(
                          '${country.region} • ${country.currencyCode}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            _coverageText(country.code),
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: hasFullToolkit
                                  ? scheme.primary
                                  : Colors.grey[800],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (isSelected)
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.75),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'Selected country',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),
                      Center(
                        child: Text(
                          'Expat Score: $score',
                          style: TextStyle(
                            color: scheme.primary,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _InfoPill(text: 'Safety: ${insight?.safety ?? 'Unknown'}'),
                          _InfoPill(
                            text:
                                'English: ${insight?.englishFriendliness ?? 'Unknown'}',
                          ),
                          _InfoPill(
                            text:
                                'Climate: ${insight?.climateComfort ?? 'Unknown'}',
                          ),
                          _InfoPill(text: _costLabel(country.code)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (insight != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.65),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            insight.bestFor,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _realityCheckText(country),
                          style: TextStyle(
                            color: Colors.grey[800],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (!hasFullToolkit) ...[
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.55),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Text(
                            'You can still save and select this country now.',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () async {
                                await context
                                    .read<AppState>()
                                    .toggleSavedCountry(country.code);
                              },
                              icon: Icon(
                                isSaved
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                              ),
                              label: Text(isSaved ? 'Saved' : 'Save'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: () async {
                                await context.read<AppState>().setCountry(country);
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('${country.name} selected')),
                                );
                              },
                              child: Text(isSelected ? 'Selected' : 'Select'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _previousSwipe(filtered),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Previous'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _nextSwipe(filtered),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Next'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildListMode(
    BuildContext context,
    AppState app,
    List<Country> filtered,
  ) {
    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final country = filtered[index];
        final insight = countryInsightsByCode[country.code];
        final score = countryExpatScore(country.code);
        final isSaved = app.isCountrySaved(country.code);
        final isSelected = app.selectedCountry.code == country.code;
        final hasFullToolkit = isLaunchCountry(country.code);

        return Card(
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(country.flag, style: const TextStyle(fontSize: 30)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            country.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${country.region} • Expat Score: $score',
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _coverageText(country.code),
                            style: TextStyle(
                              color: hasFullToolkit
                                  ? Colors.green[700]
                                  : Colors.grey[700],
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (isSelected) ...[
                            const SizedBox(height: 4),
                            const Text(
                              'Selected country',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        await context
                            .read<AppState>()
                            .toggleSavedCountry(country.code);
                      },
                      icon: Icon(
                        isSaved ? Icons.favorite : Icons.favorite_border,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _InfoPill(text: 'Safety: ${insight?.safety ?? 'Unknown'}'),
                    _InfoPill(
                      text:
                          'English: ${insight?.englishFriendliness ?? 'Unknown'}',
                    ),
                    _InfoPill(
                      text:
                          'Climate: ${insight?.climateComfort ?? 'Unknown'}',
                    ),
                    _InfoPill(text: _costLabel(country.code)),
                  ],
                ),
                const SizedBox(height: 12),
                if (insight != null)
                  Text(
                    insight.bestFor,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _realityCheckText(country),
                    style: TextStyle(
                      color: Colors.grey[800],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (!hasFullToolkit) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'Detailed toolkit for this country is limited right now.',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          await context.read<AppState>().setCountry(country);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${country.name} selected')),
                          );
                        },
                        child: Text(isSelected ? 'Selected' : 'Select'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String text;

  const _InfoPill({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}
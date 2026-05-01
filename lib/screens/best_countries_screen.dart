import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/countries.dart';
import '../data/country_insights.dart';
import '../data/country_scoring.dart';

class BestCountriesScreen extends StatelessWidget {
  const BestCountriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final rankedCountries = [...countries]
      ..sort(
        (a, b) => countryExpatScore(b.code).compareTo(countryExpatScore(a.code)),
      );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Best Countries'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Top destinations ranked using safety, healthcare, English friendliness, climate, and cost.',
            style: TextStyle(fontSize: 15),
          ),
          const SizedBox(height: 16),
          ...rankedCountries.asMap().entries.map((entry) {
            final index = entry.key;
            final country = entry.value;
            final insight = countryInsightsByCode[country.code];
            final score = countryExpatScore(country.code);
            final isSelected = app.selectedCountry.code == country.code;
            final isSaved = app.isCountrySaved(country.code);

            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          country.flag,
                          style: const TextStyle(fontSize: 28),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                country.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 17,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${country.region} • Expat Score: $score',
                                style: TextStyle(color: Colors.grey[700]),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: isSaved ? 'Remove from saved' : 'Save country',
                          onPressed: () {
                            context.read<AppState>().toggleSavedCountry(country.code);
                          },
                          icon: Icon(
                            isSaved ? Icons.favorite : Icons.favorite_border,
                          ),
                        ),
                      ],
                    ),
                    if (insight != null) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _miniChip('Safety: ${insight.safety}'),
                          _miniChip('Healthcare: ${insight.healthcare}'),
                          _miniChip('English: ${insight.englishFriendliness}'),
                          _miniChip('Climate: ${insight.climateComfort}'),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          countryScoreLabel(score),
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              context.read<AppState>().setCountry(country);
                              Navigator.pop(context);
                            },
                            child: Text(
                              isSelected ? 'Selected Country' : 'Select Country',
                            ),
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

Widget _miniChip(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.w700),
    ),
  );
}
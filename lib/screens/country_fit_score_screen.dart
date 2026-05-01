import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/country_insights.dart';

class CountryFitScoreScreen extends StatelessWidget {
  const CountryFitScoreScreen({super.key});

  int _scoreSafety(String value) {
    switch (value) {
      case 'High':
        return 20;
      case 'Good':
      case 'Medium-High':
        return 16;
      case 'Medium-Good':
        return 12;
      case 'Medium':
        return 8;
      default:
        return 4;
    }
  }

  int _scoreHealthcare(String value) {
    switch (value) {
      case 'Good':
        return 20;
      case 'Mixed-Good':
        return 14;
      case 'Mixed':
        return 8;
      default:
        return 4;
    }
  }

  int _scoreEnglish(String value) {
    switch (value) {
      case 'High':
        return 20;
      case 'Medium-High':
        return 16;
      case 'Medium':
        return 12;
      case 'Medium-Low':
        return 6;
      default:
        return 3;
    }
  }

  int _scoreClimate(String value) {
    switch (value) {
      case 'High':
        return 20;
      case 'Medium-High':
        return 16;
      case 'Medium':
        return 12;
      case 'Medium-Low':
        return 6;
      default:
        return 3;
    }
  }

  int _scoreCost(String code) {
    const budgetRank = {
      'ZA': 16,
      'MA': 18,
      'MU': 12,
      'KE': 16,
      'PT': 12,
      'ES': 10,
      'IT': 8,
      'GR': 14,
      'MT': 10,
      'GB': 6,
      'NL': 6,
      'DE': 8,
      'FR': 8,
      'IE': 6,
      'GE': 18,
      'AE': 6,
      'QA': 6,
      'OM': 12,
      'US': 6,
      'MX': 16,
      'PA': 14,
      'CA': 6,
      'CR': 12,
      'CO': 16,
      'ID': 18,
      'TH': 18,
      'VN': 18,
      'MY': 14,
      'SG': 4,
      'JP': 8,
      'AU': 6,
      'NZ': 6,
    };

    return budgetRank[code] ?? 10;
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final country = app.selectedCountry;
    final insight = countryInsightsByCode[country.code];

    if (insight == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Country Fit Score')),
        body: const Center(
          child: Text('No insight data available yet.'),
        ),
      );
    }

    final safety = _scoreSafety(insight.safety);
    final healthcare = _scoreHealthcare(insight.healthcare);
    final english = _scoreEnglish(insight.englishFriendliness);
    final climate = _scoreClimate(insight.climateComfort);
    final cost = _scoreCost(country.code);

    final total = safety + healthcare + english + climate + cost;

    String label;

    if (total >= 85) {
      label = "Excellent relocation match";
    } else if (total >= 70) {
      label = "Strong relocation option";
    } else if (total >= 55) {
      label = "Possible relocation option";
    } else {
      label = "Challenging relocation option";
    }

    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Country Fit Score"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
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
              children: [
                Text(
                  "${country.flag} ${country.name}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "$total / 100",
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(label),
              ],
            ),
          ),

          const SizedBox(height: 20),

          _ScoreRow("Safety", safety),
          _ScoreRow("Healthcare", healthcare),
          _ScoreRow("English accessibility", english),
          _ScoreRow("Climate comfort", climate),
          _ScoreRow("Cost of living", cost),

          const SizedBox(height: 20),

          Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                "This score estimates how comfortable relocating to this country may be based on safety, healthcare, language accessibility, climate and cost of living.",
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  final String label;
  final int value;

  const _ScoreRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(label),
        trailing: Text(
          "$value",
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/countries.dart';
import '../data/country_insights.dart';
import '../data/country_scoring.dart';
import 'compare_countries_screen.dart';
import 'country_dashboard_screen.dart';
import 'currency_converter_screen.dart';
import 'move_score_screen.dart';
import 'relocation_quiz_screen.dart';
import 'visa_finder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _pickCountry(BuildContext context) async {
    final picked = await showModalBottomSheet<Country>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _CountryPicker(),
    );

    if (picked != null && context.mounted) {
      await context.read<AppState>().setCountry(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final country = app.selectedCountry;
    final hasCountry = app.hasSelectedCountry;
    final name =
        app.displayName.trim().isEmpty ? 'Explorer' : app.displayName.trim();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                'assets/logo/app_icon.png',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Expatgo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Welcome, $name',
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Plan your move with clearer country choices, comparisons, and practical tools.',
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 24),

          if (!hasCountry)
            _NoCountrySelectedCard(
              onChooseCountry: () => _pickCountry(context),
            )
          else
            _SelectedCountryCard(
              country: country,
              onOpenToolkit: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CountryDashboardScreen(),
                  ),
                );
              },
              onChangeCountry: () => _pickCountry(context),
            ),

          const SizedBox(height: 24),

          _SectionHeader('Get matched'),

          Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.auto_awesome, color: scheme.primary),
              ),
              title: const Text(
                'Find your best countries',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: const Text(
                'Answer a few quick questions and get matched.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RelocationQuizScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          _SectionHeader('Tools'),

          _Tile(
            icon: Icons.badge_outlined,
            title: 'Visa Finder',
            subtitle: hasCountry
                ? 'Find the best visa route for your situation'
                : 'Choose a country first to explore visa options',
            onTap: () {
              if (!hasCountry) {
                _pickCountry(context);
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const VisaFinderScreen(),
                ),
              );
            },
          ),
          _Tile(
            icon: Icons.public,
            title: 'Country Toolkit',
            subtitle: hasCountry
                ? 'Visas, jobs, cost of living, and practical guidance'
                : 'Choose a country first to view visas, jobs, cost of living, and guidance',
            onTap: () {
              if (!hasCountry) {
                _pickCountry(context);
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CountryDashboardScreen(),
                ),
              );
            },
          ),
          _Tile(
            icon: Icons.track_changes,
            title: 'Move Readiness',
            subtitle: hasCountry
                ? 'Track your relocation progress'
                : 'Choose a country first to track your relocation progress',
            onTap: () {
              if (!hasCountry) {
                _pickCountry(context);
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MoveScoreScreen(),
                ),
              );
            },
          ),
          _Tile(
            icon: Icons.compare_arrows,
            title: 'Compare Countries',
            subtitle: 'See destinations side by side',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CompareCountriesScreen(),
                ),
              );
            },
          ),
          _Tile(
            icon: Icons.currency_exchange,
            title: 'Currency Converter',
            subtitle: hasCountry
                ? 'Convert budgets and living costs from ${country.currencyCode} or other currencies'
                : 'Convert budgets and living costs between currencies',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CurrencyConverterScreen(
                    initialFromCurrency:
                        hasCountry ? country.currencyCode : 'EUR',
                    initialToCurrency: app.currencyOverride ?? 'USD',
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          Card(
            elevation: 0,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Use Expatgo to explore countries, compare options, and plan your move with more clarity.',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectedCountryCard extends StatelessWidget {
  final Country country;
  final VoidCallback onOpenToolkit;
  final VoidCallback onChangeCountry;

  const _SelectedCountryCard({
    required this.country,
    required this.onOpenToolkit,
    required this.onChangeCountry,
  });

  @override
  Widget build(BuildContext context) {
    final insight = countryInsightsByCode[country.code];
    final score = countryExpatScore(country.code);
    final scheme = Theme.of(context).colorScheme;

    return Container(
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
          const Text(
            'Current country',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(country.flag, style: const TextStyle(fontSize: 34)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      country.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Expat Score: $score • ${countryScoreLabel(score)}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (insight != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Safety: ${insight.safety} • English: ${insight.englishFriendliness}',
                        style: TextStyle(
                          color: Colors.grey[800],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: onOpenToolkit,
                  child: const Text('Open toolkit'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: onChangeCountry,
                  child: const Text('Change country'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NoCountrySelectedCard extends StatelessWidget {
  final VoidCallback onChooseCountry;

  const _NoCountrySelectedCard({
    required this.onChooseCountry,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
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
          const Text(
            'No country selected yet',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose a country to see your expat score, visa options, toolkit, cost planning, and move tools.',
            style: TextStyle(
              color: Colors.grey[800],
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: onChooseCountry,
                  child: const Text('Choose country'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: onChooseCountry,
                  child: const Text('Browse countries'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: scheme.primary),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _CountryPicker extends StatelessWidget {
  const _CountryPicker();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: countries.map((c) {
        return ListTile(
          leading: Text(c.flag),
          title: Text(c.name),
          onTap: () => Navigator.pop(context, c),
        );
      }).toList(),
    );
  }
}
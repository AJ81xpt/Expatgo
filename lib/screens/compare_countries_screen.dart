import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/countries.dart';
import '../data/country_insights.dart';
import '../data/country_scoring.dart';

class CompareCountriesScreen extends StatefulWidget {
  const CompareCountriesScreen({super.key});

  @override
  State<CompareCountriesScreen> createState() =>
      _CompareCountriesScreenState();
}

class _CompareCountriesScreenState extends State<CompareCountriesScreen> {
  Country? left;
  Country? right;

  Future<void> pick(bool isLeft) async {
    final picked = await showModalBottomSheet<Country>(
      context: context,
      showDragHandle: true,
      builder: (_) => _Picker(),
    );

    if (picked == null) return;

    setState(() {
      if (isLeft) {
        left = picked;
      } else {
        right = picked;
      }
    });
  }

  Widget card(Country c) {
    final score = countryExpatScore(c.code);

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Theme.of(context).colorScheme.primaryContainer,
        ),
        child: Column(
          children: [
            Text(c.flag, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 6),
            Text(
              c.name,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              'Score $score',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }

  Widget row(String label, String l, String r) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(l, textAlign: TextAlign.center)),
          SizedBox(
            width: 110,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
          Expanded(child: Text(r, textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Compare')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Compare countries',
            style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'See how destinations stack up side by side.',
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => pick(true),
                  child: Text(left?.name ?? 'Select country'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => pick(false),
                  child: Text(right?.name ?? 'Select country'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          if (left != null && right != null) ...[
            Row(
              children: [
                card(left!),
                const SizedBox(width: 10),
                card(right!),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Builder(builder: (_) {
                  final l = countryInsightsByCode[left!.code];
                  final r = countryInsightsByCode[right!.code];

                  return Column(
                    children: [
                      row('Safety', l?.safety ?? '-', r?.safety ?? '-'),
                      row('Healthcare',
                          l?.healthcare ?? '-', r?.healthcare ?? '-'),
                      row('English',
                          l?.englishFriendliness ?? '-', r?.englishFriendliness ?? '-'),
                      row('Climate',
                          l?.climateComfort ?? '-', r?.climateComfort ?? '-'),
                    ],
                  );
                }),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              elevation: 0,
              child: const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Use this as a quick comparison, then explore each country in more detail.',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ] else ...[
            const Card(
              elevation: 0,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Select two countries to start comparing.',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Picker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: countries
          .map(
            (c) => ListTile(
              leading: Text(c.flag),
              title: Text(c.name),
              onTap: () => Navigator.pop(context, c),
            ),
          )
          .toList(),
    );
  }
}
import 'package:flutter/material.dart';

import '../utils/recommendation_engine.dart';
import 'quiz_results_screen.dart';

class RelocationQuizScreen extends StatefulWidget {
  const RelocationQuizScreen({super.key});

  @override
  State<RelocationQuizScreen> createState() =>
      _RelocationQuizScreenState();
}

class _RelocationQuizScreenState
    extends State<RelocationQuizScreen> {
  int _step = 0;

  String lifestyle = '';
  String climate = '';
  String budget = '';
  String english = '';
  String priority = '';

  final List<String> _titles = const [
    'Preferred lifestyle',
    'Preferred climate',
    'Budget expectation',
    'English support importance',
    'Top priority',
  ];

  double get _progress => (_step + 1) / _titles.length;

  void _next() {
    if (_step < _titles.length - 1) {
      setState(() {
        _step++;
      });
    } else {
      final result = buildRecommendation(
        lifestyle: lifestyle,
        climate: climate,
        budget: budget,
        english: english,
        priority: priority,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => QuizResultsScreen(
            personalityTitle: result.personalityTitle,
            personalityDescription: result.personalityDescription,
            topCountryCode: result.topCountryCode,
            alternativeCountryCodes: result.alternativeCountryCodes,

            // ✅ NEW FIELDS (this is what you asked for)
            matchScore: result.matchScore,
            whyItMatched: result.whyItMatched,
            alternativeReasons: result.alternativeReasons,
          ),
        ),
      );
    }
  }

  void _back() {
    if (_step > 0) {
      setState(() {
        _step--;
      });
    } else {
      Navigator.pop(context);
    }
  }

  List<String> _optionsForStep() {
    switch (_step) {
      case 0:
        return ['Beach', 'City', 'Quiet'];
      case 1:
        return ['Warm', 'Mixed', 'Cool'];
      case 2:
        return ['Low', 'Medium', 'High'];
      case 3:
        return ['High', 'Medium', 'Low'];
      case 4:
        return ['Safety', 'Cost', 'Career', 'Lifestyle'];
      default:
        return [];
    }
  }

  String _selectedForStep() {
    switch (_step) {
      case 0:
        return lifestyle;
      case 1:
        return climate;
      case 2:
        return budget;
      case 3:
        return english;
      case 4:
        return priority;
      default:
        return '';
    }
  }

  void _setSelected(String value) {
    setState(() {
      switch (_step) {
        case 0:
          lifestyle = value;
          break;
        case 1:
          climate = value;
          break;
        case 2:
          budget = value;
          break;
        case 3:
          english = value;
          break;
        case 4:
          priority = value;
          break;
      }
    });
  }

  bool get _canContinue => _selectedForStep().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final options = _optionsForStep();
    final selected = _selectedForStep();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Find My Best Countries'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔥 HEADER CARD
            Container(
              padding: const EdgeInsets.all(22),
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
                    'Relocation quiz 🌍',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Step ${_step + 1} of ${_titles.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🧠 QUESTION
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                _titles[_step],
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // OPTIONS
            Expanded(
              child: ListView(
                children: options.map((option) {
                  final isSelected = option == selected;

                  return Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(
                        option,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      trailing: isSelected
                          ? Icon(
                              Icons.check_circle,
                              color: scheme.primary,
                            )
                          : const Icon(Icons.chevron_right),
                      onTap: () => _setSelected(option),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            // NAV BUTTONS
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _back,
                    child: Text(_step == 0 ? 'Close' : 'Back'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _canContinue ? _next : null,
                    child: Text(
                      _step == _titles.length - 1
                          ? 'See result'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
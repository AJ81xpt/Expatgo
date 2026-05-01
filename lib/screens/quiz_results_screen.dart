import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../app_state.dart';
import '../data/countries.dart';
import 'compare_countries_screen.dart';
import 'country_dashboard_screen.dart';

class QuizResultsScreen extends StatefulWidget {
  final String personalityTitle;
  final String personalityDescription;
  final String topCountryCode;
  final List<String> alternativeCountryCodes;
  final int matchScore;
  final String whyItMatched;
  final Map<String, String> alternativeReasons;

  const QuizResultsScreen({
    super.key,
    required this.personalityTitle,
    required this.personalityDescription,
    required this.topCountryCode,
    required this.alternativeCountryCodes,
    required this.matchScore,
    required this.whyItMatched,
    required this.alternativeReasons,
  });

  @override
  State<QuizResultsScreen> createState() => _QuizResultsScreenState();
}

class _QuizResultsScreenState extends State<QuizResultsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scoreAnimation;

  IconData _iconForPersonality() {
    switch (widget.personalityTitle) {
      case 'Coastal Explorer':
        return Icons.beach_access_outlined;
      case 'Global Professional':
        return Icons.business_center_outlined;
      case 'Budget Adventurer':
        return Icons.savings_outlined;
      case 'Careful Planner':
        return Icons.verified_user_outlined;
      case 'Northern Strategist':
        return Icons.public_outlined;
      case 'Sun-Seeking Strategist':
        return Icons.wb_sunny_outlined;
      default:
        return Icons.travel_explore_outlined;
    }
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _scoreAnimation = Tween<double>(
      begin: 0,
      end: widget.matchScore / 100,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final app = context.read<AppState>();
      final topCountry = countries.firstWhere(
        (c) => c.code == widget.topCountryCode,
        orElse: () => countries.first,
      );

      app.setCountry(topCountry);
      if (!app.isCountrySaved(topCountry.code)) {
        app.toggleSavedCountry(topCountry.code);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _shareResult(Country topCountry) {
    final text =
        'I’m a ${widget.personalityTitle} 🌍\n\nMy best Expatgo match is ${topCountry.name} ${topCountry.flag}\n${widget.matchScore}% match\n\n${widget.whyItMatched}';
    Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final app = context.watch<AppState>();

    final topCountry = countries.firstWhere(
      (c) => c.code == widget.topCountryCode,
      orElse: () => countries.first,
    );

    final alternatives = widget.alternativeCountryCodes
        .map(
          (code) => countries.firstWhere(
            (c) => c.code == code,
            orElse: () => countries.first,
          ),
        )
        .toList();

    final isSaved = app.isCountrySaved(topCountry.code);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Result'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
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
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Expat Type',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        _iconForPersonality(),
                        color: scheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.personalityTitle,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  widget.personalityDescription,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Top Match',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      topCountry.flag,
                      style: const TextStyle(fontSize: 42),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            topCountry.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${widget.matchScore}% match',
                            style: TextStyle(
                              color: scheme.primary,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AnimatedBuilder(
                  animation: _scoreAnimation,
                  builder: (context, _) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: _scoreAnimation.value,
                        minHeight: 12,
                        backgroundColor: Colors.white.withOpacity(0.5),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    widget.whyItMatched,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      context.read<AppState>().setCountry(topCountry);
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text('Choose this country'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      context.read<AppState>().toggleSavedCountry(topCountry.code);
                    },
                    icon: Icon(
                      isSaved ? Icons.favorite : Icons.favorite_border,
                    ),
                    label: Text(isSaved ? 'Saved' : 'Save country'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _shareResult(topCountry),
                    icon: const Icon(Icons.share_outlined),
                    label: const Text('Share my result'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Take action',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.public),
              title: const Text(
                'Open country toolkit',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: Text('Explore ${topCountry.name} in more detail'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                context.read<AppState>().setCountry(topCountry);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CountryDashboardScreen(),
                  ),
                );
              },
            ),
          ),
          Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.compare_arrows),
              title: const Text(
                'Compare countries',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: const Text('Put your options side by side'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                context.read<AppState>().setCountry(topCountry);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CompareCountriesScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Strong Alternatives',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          ...alternatives.map(
            (country) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Text(
                  country.flag,
                  style: const TextStyle(fontSize: 28),
                ),
                title: Text(
                  country.name,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                subtitle: Text(
                  widget.alternativeReasons[country.code] ?? 'Another strong fit',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.read<AppState>().setCountry(country);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CountryDashboardScreen(),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SelectableText(
                'I’m a ${widget.personalityTitle} 🌍\n\nMy best Expatgo match is ${topCountry.name} ${topCountry.flag}\n${widget.matchScore}% match',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
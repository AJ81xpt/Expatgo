import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../config/launch_config.dart';
import '../data/country_insights.dart';
import '../data/country_scoring.dart';
import '../data/country_trust.dart';
import '../data/expat_cities.dart';
import '../data/sources.dart';
import '../utils/link_utils.dart';
import 'compare_countries_screen.dart';
import 'cost_screen.dart';
import 'currency_converter_screen.dart';
import 'move_score_screen.dart';
import 'reality_check_screen.dart';
import 'visa_finder_screen.dart';

class CountryDashboardScreen extends StatefulWidget {
  const CountryDashboardScreen({super.key});

  @override
  State<CountryDashboardScreen> createState() => _CountryDashboardScreenState();
}

class _CountryDashboardScreenState extends State<CountryDashboardScreen> {
  void _openCitySheet(BuildContext context, ExpatCity city) {
    final scheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  city.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  city.summary,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                _CityInfoRow(
                  icon: Icons.groups_2_outlined,
                  label: 'Best for',
                  value: city.bestFor,
                ),
                _CityInfoRow(
                  icon: Icons.euro_outlined,
                  label: 'Cost feel',
                  value: city.costFeel,
                ),
                _CityInfoRow(
                  icon: Icons.lightbulb_outline,
                  label: 'Notes',
                  value: city.notes,
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Text(
                    'City guides can expand later with neighborhoods, housing feel, internet quality, and expat-community notes.',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  bool _hasLink(String? value) {
    if (value == null) return false;
    final v = value.trim();
    return v.isNotEmpty &&
        (v.startsWith('http://') || v.startsWith('https://'));
  }

  String _jobLabel(String url) {
    final lower = url.toLowerCase();

    if (lower.contains('linkedin')) return 'LinkedIn Jobs';
    if (lower.contains('indeed')) return 'Indeed';
    if (lower.contains('glassdoor')) return 'Glassdoor';
    if (lower.contains('remoteok')) return 'RemoteOK';
    if (lower.contains('bayt')) return 'Bayt';
    if (lower.contains('careers24')) return 'Careers24';
    if (lower.contains('landing.jobs')) return 'Landing.jobs';
    if (lower.contains('itjobs')) return 'ITJobs';
    if (lower.contains('jobbank')) return 'Job Bank';
    if (lower.contains('seek')) return 'Seek';
    return 'Job site';
  }

  String _jobSubtitle(String url) {
    final lower = url.toLowerCase();

    if (lower.contains('linkedin')) return 'Professional roles and networking';
    if (lower.contains('indeed')) return 'General job listings';
    if (lower.contains('glassdoor')) {
      return 'Jobs, salaries, and company reviews';
    }
    if (lower.contains('remoteok')) return 'Remote-friendly roles';
    if (lower.contains('bayt')) return 'Regional jobs platform';
    if (lower.contains('careers24')) return 'South African jobs platform';
    if (lower.contains('landing.jobs')) return 'Tech jobs platform';
    if (lower.contains('itjobs')) return 'IT job listings';
    if (lower.contains('jobbank')) return 'Official Canadian job listings';
    if (lower.contains('seek')) return 'Australian jobs platform';
    return 'Open job listings';
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final country = app.selectedCountry;
    final insight = countryInsightsByCode[country.code];
    final trust = countryTrustByCode[country.code];
    final sources = sourcesByCountry[country.code];
    final cities = expatCitiesByCountry[country.code] ?? const <ExpatCity>[];
    final score = countryExpatScore(country.code);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final hasFullToolkit = isLaunchCountry(country.code);
    final hasCities = cities.isNotEmpty;
    final hasInsight = insight != null;
    final hasSources = sources != null;

    final immigrationLink = sources == null
        ? null
        : (_hasLink(sources.immigration) ? sources.immigration : null);
    final taxLink =
        sources == null ? null : (_hasLink(sources.tax) ? sources.tax : null);
    final healthcareLink = sources == null
        ? null
        : (_hasLink(sources.healthcare) ? sources.healthcare : null);
    final housingLink = sources == null
        ? null
        : (_hasLink(sources.housing) ? sources.housing : null);

    final officialResources = <Widget>[
      if (immigrationLink != null)
        _ActionCard(
          icon: Icons.account_balance_outlined,
          title: 'Immigration',
          subtitle: 'Official visa, residency, and entry guidance',
          onTap: () => openExternalLink(context, immigrationLink),
        ),
      if (taxLink != null)
        _ActionCard(
          icon: Icons.receipt_long_outlined,
          title: 'Tax',
          subtitle: 'Official tax authority information',
          onTap: () => openExternalLink(context, taxLink),
        ),
      if (healthcareLink != null)
        _ActionCard(
          icon: Icons.local_hospital_outlined,
          title: 'Healthcare',
          subtitle: 'Official health system information',
          onTap: () => openExternalLink(context, healthcareLink),
        ),
      if (housingLink != null)
        _ActionCard(
          icon: Icons.home_work_outlined,
          title: 'Housing',
          subtitle: 'Property and rental search platforms',
          onTap: () => openExternalLink(context, housingLink),
        ),
    ];

    final validJobs = sources == null
        ? <String>[]
        : sources.jobs.where((j) => _hasLink(j)).toList();

    final supportText = hasFullToolkit
        ? 'Full support'
        : 'Partial support';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Toolkit'),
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
                  '${country.flag} ${country.name}',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Expat Score: $score • ${countryScoreLabel(score)}',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _pill(country.region),
                    _pill(country.currencyCode),
                    _pill(supportText),
                    if (insight != null) _pill('Safety: ${insight.safety}'),
                    if (insight != null)
                      _pill('English: ${insight.englishFriendliness}'),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          Text(
            'Snapshot',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          if (hasInsight) ...[
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'Safety',
                    value: insight!.safety,
                    icon: Icons.shield_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    label: 'Healthcare',
                    value: insight.healthcare,
                    icon: Icons.local_hospital_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'English',
                    value: insight.englishFriendliness,
                    icon: Icons.translate_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    label: 'Climate',
                    value: insight.climateComfort,
                    icon: Icons.wb_sunny_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  insight.bestFor,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            if (trust != null)
              Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Safety level: ${trust.safetyLevel}',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        trust.safetyNote,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Based on: ${trust.sourceLabel}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ] else
            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Detailed country insights are still being expanded for ${country.name}.',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

          const SizedBox(height: 24),
          Text(
            'Planning tools',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          _ActionCard(
            icon: Icons.badge_outlined,
            title: 'Visa Finder',
            subtitle: hasFullToolkit
                ? 'Work out which visa route to research first'
                : 'Visa planning starter',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const VisaFinderScreen()),
              );
            },
          ),
          _ActionCard(
            icon: Icons.euro_outlined,
            title: 'Cost Calculator',
            subtitle: hasFullToolkit
                ? 'Estimate monthly living costs'
                : 'Use cost planning where available',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CostScreen()),
              );
            },
          ),
          _ActionCard(
            icon: Icons.currency_exchange,
            title: 'Currency Converter',
            subtitle: 'Convert budgets and living costs',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CurrencyConverterScreen(
                    initialFromCurrency: country.currencyCode,
                    initialToCurrency: app.currencyOverride ?? 'USD',
                  ),
                ),
              );
            },
          ),
          _ActionCard(
            icon: Icons.track_changes_outlined,
            title: 'Move Readiness',
            subtitle: 'Track your relocation progress',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MoveScoreScreen()),
              );
            },
          ),
          _ActionCard(
            icon: Icons.compare_arrows_outlined,
            title: 'Compare Countries',
            subtitle: 'See how destinations stack up side by side',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CompareCountriesScreen(),
                ),
              );
            },
          ),
          _ActionCard(
            icon: Icons.fact_check_outlined,
            title: 'Reality Check',
            subtitle: hasFullToolkit
                ? 'See the practical day-to-day picture'
                : 'Practical planning notes',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RealityCheckScreen(),
                ),
              );
            },
          ),

          if (!hasFullToolkit) ...[
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'This country currently has partial support. Core planning tools are available, and detailed calculators, city guides, and resources will expand over time.',
                  style: TextStyle(
                    color: Colors.grey[800],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: 24),
          Text(
            'Best cities for expats',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          if (!hasCities)
            Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'City recommendations are still being added for ${country.name}.',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
          else
            ...cities.map(
              (city) => _ActionCard(
                icon: Icons.location_city_outlined,
                title: city.name,
                subtitle: city.summary,
                onTap: () => _openCitySheet(context, city),
              ),
            ),

          if (officialResources.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'Official resources',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            ...officialResources,
          ] else if (!hasSources) ...[
            const SizedBox(height: 24),
            Text(
              'Official resources',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Official resources are still being gathered for ${country.name}.',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],

          if (validJobs.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'Work & jobs',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            ...validJobs.map(
              (jobUrl) => _ActionCard(
                icon: Icons.work_outline,
                title: _jobLabel(jobUrl),
                subtitle: _jobSubtitle(jobUrl),
                onTap: () => openExternalLink(context, jobUrl),
              ),
            ),
          ],

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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

class _CityInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _CityInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary, size: 20),
          const SizedBox(width: 10),
          SizedBox(
            width: 82,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: scheme.primary),
            const SizedBox(height: 10),
            Text(label, style: TextStyle(color: Colors.grey[700])),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionCard({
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
      margin: const EdgeInsets.only(bottom: 10),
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
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
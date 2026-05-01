import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_state.dart';
import '../data/country_insights.dart';
import '../data/sources.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppState>().markViewedExplore();
    });
  }

  Future<void> _openLink(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open: $url')),
      );
    }
  }

  String _jobLabel(String url) {
    final lower = url.toLowerCase();

    if (lower.contains('linkedin')) return 'LinkedIn Jobs';
    if (lower.contains('indeed')) return 'Indeed';
    if (lower.contains('glassdoor')) return 'Glassdoor';
    if (lower.contains('remoteok')) return 'RemoteOK';
    if (lower.contains('bayt')) return 'Bayt';
    if (lower.contains('careers24')) return 'Careers24';

    return 'Job site';
  }

  String _jobSubtitle(String url) {
    final lower = url.toLowerCase();

    if (lower.contains('linkedin')) return 'Professional roles and networking';
    if (lower.contains('indeed')) return 'General job listings';
    if (lower.contains('glassdoor')) return 'Jobs, salaries, and reviews';
    if (lower.contains('remoteok')) return 'Remote-friendly roles';
    if (lower.contains('bayt')) return 'Regional jobs platform';
    if (lower.contains('careers24')) return 'South African jobs platform';

    return 'Open job listings';
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final country = app.selectedCountry;
    final sources = sourcesByCountry[country.code];
    final insight = countryInsightsByCode[country.code];
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                colors: [scheme.primaryContainer, scheme.secondaryContainer],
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
                const Text(
                  'Research your destination using official resources, practical links, and daily-life signals.',
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _pill(context, country.region),
                    _pill(context, country.currencyCode),
                    if (insight != null) _pill(context, 'Safety: ${insight.safety}'),
                  ],
                ),
              ],
            ),
          ),

          if (insight != null) ...[
            const SizedBox(height: 20),
            Text(
              'Country snapshot',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'Safety',
                    value: insight.safety,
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
          ],

          const SizedBox(height: 20),
          Text(
            'Official essentials',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 10),

          if (sources == null)
            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No source data yet for ${country.name}.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else ...[
            _ExploreCard(
              icon: Icons.badge_outlined,
              title: 'Immigration',
              subtitle: 'Visas, residency, and entry rules',
              onTap: () => _openLink(context, sources.immigration),
            ),
            _ExploreCard(
              icon: Icons.receipt_long_outlined,
              title: 'Tax',
              subtitle: 'Tax authority and tax-related guidance',
              onTap: () => _openLink(context, sources.tax),
            ),
            _ExploreCard(
              icon: Icons.local_hospital_outlined,
              title: 'Healthcare',
              subtitle: 'Health system and public healthcare information',
              onTap: () => _openLink(context, sources.healthcare),
            ),

            const SizedBox(height: 18),
            Text(
              'Living there',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            _ExploreCard(
              icon: Icons.home_work_outlined,
              title: 'Housing',
              subtitle: 'Property and rental search sources',
              onTap: () => _openLink(context, sources.housing),
            ),
            _ExploreCard(
              icon: Icons.groups_outlined,
              title: 'Expat resources',
              subtitle: 'Practical guides and expat-focused information',
              onTap: () => _openLink(context, sources.expat),
            ),

            const SizedBox(height: 18),
            Text(
              'Work & jobs',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            if (sources.jobs.isEmpty)
              Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'No jobs sources added yet for ${country.name}.',
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              ...sources.jobs.map(
                (jobUrl) => _ExploreCard(
                  icon: Icons.work_outline,
                  title: _jobLabel(jobUrl),
                  subtitle: _jobSubtitle(jobUrl),
                  onTap: () => _openLink(context, jobUrl),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _pill(BuildContext context, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.65),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w700),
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
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExploreCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ExploreCard({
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
        trailing: const Icon(Icons.open_in_new),
        onTap: onTap,
      ),
    );
  }
}
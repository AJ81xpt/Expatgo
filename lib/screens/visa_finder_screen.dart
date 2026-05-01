import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/countries.dart';
import '../data/sources.dart';
import '../utils/link_utils.dart';

class VisaFinderScreen extends StatefulWidget {
  const VisaFinderScreen({super.key});

  @override
  State<VisaFinderScreen> createState() => _VisaFinderScreenState();
}

class _VisaFinderScreenState extends State<VisaFinderScreen> {
  String _citizenshipRegion = 'Other';
  String _stayLength = '1+ years';
  String _mainGoal = 'Remote work';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppState>().markViewedVisa();
    });
  }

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
    final source = sourcesByCountry[country.code];
    final allRoutes = visaRoutesByCountry[country.code] ?? defaultVisaRoutes;

    final ranked = _rankRoutes(allRoutes, country.code);
    final bestMatch = ranked.isNotEmpty ? ranked.first : null;
    final alternatives = ranked.length > 1 ? ranked.skip(1).take(2).toList() : <RouteResult>[];
    final weak = ranked.where((r) => r.score < 25).take(2).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Visa Finder'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HeroCard(
            title: '${country.flag} ${country.name}',
            subtitle: 'Find the best visa route for your situation',
            onChangeCountry: () => _pickCountry(context),
          ),
          const SizedBox(height: 16),
          _InputCard(
            citizenshipRegion: _citizenshipRegion,
            stayLength: _stayLength,
            mainGoal: _mainGoal,
            onCitizenshipChanged: (v) => setState(() => _citizenshipRegion = v),
            onStayChanged: (v) => setState(() => _stayLength = v),
            onGoalChanged: (v) => setState(() => _mainGoal = v),
          ),
          const SizedBox(height: 16),
          if (bestMatch != null)
            _BestMatchCard(
              result: bestMatch,
              officialUrl: source?.immigration,
            ),
          if (alternatives.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionTitle('Other possible routes'),
            const SizedBox(height: 12),
            ...alternatives.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _VisaRouteCard(
                  result: r,
                  officialUrl: source?.immigration,
                ),
              ),
            ),
          ],
          if (weak.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionTitle('Less suitable for your answers'),
            const SizedBox(height: 12),
            ...weak.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _VisaRouteCard(
                  result: r,
                  officialUrl: source?.immigration,
                  compact: true,
                ),
              ),
            ),
          ],
          if (source?.immigration != null) ...[
            const SizedBox(height: 16),
            _OfficialLinkCard(
              title: 'Official visa source',
              subtitle: 'Open the official immigration or visa website',
              url: source!.immigration,
            ),
          ],
          const SizedBox(height: 16),
          const _VisaNotesCard(),
        ],
      ),
    );
  }

  List<RouteResult> _rankRoutes(List<VisaRoute> routes, String countryCode) {
    final results = <RouteResult>[];

    for (final route in routes) {
      var score = 0;
      final reasons = <String>[];

      if (route.allowedRegions.isNotEmpty &&
          !route.allowedRegions.contains(_citizenshipRegion)) {
        continue;
      }

      if (_citizenshipRegion == 'EU/EEA' &&
          _isEuDestination(countryCode) &&
          route.id == 'eu_free_movement') {
        score += 100;
        reasons.add('You are from the EU / EEA and this destination supports free movement.');
      }

      if (route.goal == _mainGoal) {
        score += 40;
        reasons.add('This route matches your main reason for moving.');
      } else if (route.goal == 'General') {
        score += 8;
      }

      if (_stayLength == route.bestStay) {
        score += 18;
        reasons.add('This route fits your planned stay length.');
      } else if (_stayLength == 'Permanent move' && route.longTermFriendly) {
        score += 10;
        reasons.add('This route can support a longer-term move.');
      }

      results.add(
        RouteResult(
          route: route,
          score: score,
          reasons: reasons,
        ),
      );
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results;
  }

  bool _isEuDestination(String code) {
    const euCodes = {
      'PT',
      'ES',
      'IT',
      'GR',
      'MT',
      'IE',
      'DE',
      'NL',
      'FR',
      'SE',
      'DK',
    };
    return euCodes.contains(code);
  }
}

class VisaRoute {
  final String id;
  final String title;
  final String goal;
  final String bestFor;
  final String difficulty;
  final String stayLength;
  final String bestStay;
  final bool longTermFriendly;
  final String workRights;
  final String usuallyNeeds;
  final String notIdealFor;
  final String summary;
  final List<String> allowedRegions;

  const VisaRoute({
    required this.id,
    required this.title,
    required this.goal,
    required this.bestFor,
    required this.difficulty,
    required this.stayLength,
    required this.bestStay,
    required this.longTermFriendly,
    required this.workRights,
    required this.usuallyNeeds,
    required this.notIdealFor,
    required this.summary,
    this.allowedRegions = const [],
  });
}

class RouteResult {
  final VisaRoute route;
  final int score;
  final List<String> reasons;

  RouteResult({
    required this.route,
    required this.score,
    required this.reasons,
  });
}

const List<VisaRoute> defaultVisaRoutes = [
  VisaRoute(
    id: 'work',
    title: 'Work Visa',
    goal: 'Local employment',
    bestFor: 'People with a local job offer',
    difficulty: 'Medium-Hard',
    stayLength: 'Usually tied to a work permit or contract',
    bestStay: '1+ years',
    longTermFriendly: true,
    workRights: 'Local work generally allowed when approved',
    usuallyNeeds: 'Job offer, employer support, qualifications, passport',
    notIdealFor: 'People moving without work or financial proof',
    summary: 'Most countries offer some form of employer-sponsored work route.',
  ),
  VisaRoute(
    id: 'remote',
    title: 'Remote / Digital Nomad Route',
    goal: 'Remote work',
    bestFor: 'Remote workers paid from abroad',
    difficulty: 'Medium',
    stayLength: 'Usually temporary to medium-term',
    bestStay: '3–12 months',
    longTermFriendly: true,
    workRights: 'Remote foreign income usually expected',
    usuallyNeeds: 'Income proof, contracts, savings, insurance, passport',
    notIdealFor: 'People seeking immediate local employment',
    summary: 'A common option where digital nomad schemes exist.',
  ),
  VisaRoute(
    id: 'passive',
    title: 'Passive Income / Residency Route',
    goal: 'Retirement / passive income',
    bestFor: 'Retirees or financially independent movers',
    difficulty: 'Medium',
    stayLength: 'Often long-stay or residency focused',
    bestStay: 'Permanent move',
    longTermFriendly: true,
    workRights: 'Often limited for local salaried work',
    usuallyNeeds: 'Savings or passive income proof, insurance, accommodation',
    notIdealFor: 'People without financial cushion',
    summary: 'Useful where countries support long-stay residency via funds.',
  ),
];

final Map<String, List<VisaRoute>> visaRoutesByCountry = {
  'PT': const [
    VisaRoute(
      id: 'eu_free_movement',
      title: 'EU Free Movement / Registration',
      goal: 'General',
      bestFor: 'EU / EEA citizens moving to Portugal',
      difficulty: 'Easy',
      stayLength: 'Residency registration rather than classic visa route',
      bestStay: 'Permanent move',
      longTermFriendly: true,
      workRights: 'Local work and residence generally easier under EU rules',
      usuallyNeeds: 'EU/EEA citizenship, address registration, tax/admin setup',
      notIdealFor: 'Non-EU applicants',
      summary: 'EU/EEA citizens usually do not need a traditional visa for Portugal.',
      allowedRegions: ['EU/EEA'],
    ),
    VisaRoute(
      id: 'pt_d7',
      title: 'D7 Passive Income Visa',
      goal: 'Retirement / passive income',
      bestFor: 'Retirees, passive-income applicants, financially independent movers',
      difficulty: 'Medium',
      stayLength: 'Long-stay with residency pathway',
      bestStay: 'Permanent move',
      longTermFriendly: true,
      workRights: 'Primarily income-backed residency, not job-offer based',
      usuallyNeeds: 'Income or savings proof, accommodation, insurance, passport',
      notIdealFor: 'Applicants without provable recurring funds',
      summary: 'One of Portugal’s best-known long-stay options for income-backed relocation.',
    ),
    VisaRoute(
      id: 'pt_digital_nomad',
      title: 'Digital Nomad Visa',
      goal: 'Remote work',
      bestFor: 'Remote employees and freelancers earning abroad',
      difficulty: 'Medium',
      stayLength: 'Long-stay option with remote-work focus',
      bestStay: '1+ years',
      longTermFriendly: true,
      workRights: 'Remote foreign work generally expected',
      usuallyNeeds: 'Income proof, remote work evidence, insurance, passport',
      notIdealFor: 'People planning to rely on local Portuguese employment immediately',
      summary: 'Strong route for remote workers who want Portugal as a base.',
    ),
    VisaRoute(
      id: 'pt_work',
      title: 'Work Visa',
      goal: 'Local employment',
      bestFor: 'Applicants with local employment',
      difficulty: 'Medium-Hard',
      stayLength: 'Usually tied to work authorization',
      bestStay: '1+ years',
      longTermFriendly: true,
      workRights: 'Local employment allowed when approved',
      usuallyNeeds: 'Job offer, employer support, passport, supporting documents',
      notIdealFor: 'People without a job offer',
      summary: 'A practical route when a Portuguese employer is involved.',
    ),
  ],
  'ES': const [
    VisaRoute(
      id: 'eu_free_movement',
      title: 'EU Free Movement / Registration',
      goal: 'General',
      bestFor: 'EU / EEA citizens moving to Spain',
      difficulty: 'Easy',
      stayLength: 'Registration pathway rather than classic visa',
      bestStay: 'Permanent move',
      longTermFriendly: true,
      workRights: 'Local work and residence generally easier under EU rules',
      usuallyNeeds: 'EU/EEA citizenship, registration, address/admin setup',
      notIdealFor: 'Non-EU applicants',
      summary: 'EU/EEA citizens usually do not need a traditional visa for Spain.',
      allowedRegions: ['EU/EEA'],
    ),
    VisaRoute(
      id: 'es_digital_nomad',
      title: 'Digital Nomad Visa',
      goal: 'Remote work',
      bestFor: 'Remote workers and freelancers',
      difficulty: 'Medium',
      stayLength: 'Long-stay route for remote work',
      bestStay: '1+ years',
      longTermFriendly: true,
      workRights: 'Remote foreign income generally expected',
      usuallyNeeds: 'Income proof, work contracts, insurance, passport',
      notIdealFor: 'Applicants without stable income',
      summary: 'Spain’s digital nomad route is one of its most attractive expat pathways.',
    ),
    VisaRoute(
      id: 'es_non_lucrative',
      title: 'Non-Lucrative Visa',
      goal: 'Retirement / passive income',
      bestFor: 'People relocating without working locally',
      difficulty: 'Medium',
      stayLength: 'Long-stay residency route',
      bestStay: '1+ years',
      longTermFriendly: true,
      workRights: 'Local work generally not intended',
      usuallyNeeds: 'Savings or income proof, insurance, accommodation, passport',
      notIdealFor: 'People needing local employment fast',
      summary: 'Useful for financially secure movers focused on residency first.',
    ),
    VisaRoute(
      id: 'es_work',
      title: 'Work Visa',
      goal: 'Local employment',
      bestFor: 'Applicants with Spanish employment support',
      difficulty: 'Hard',
      stayLength: 'Typically tied to employment approval',
      bestStay: '1+ years',
      longTermFriendly: true,
      workRights: 'Local work permitted when approved',
      usuallyNeeds: 'Job offer, employer process, passport, qualifications',
      notIdealFor: 'People without employer sponsorship',
      summary: 'Usually most relevant when you already have a job pathway.',
    ),
  ],
  'GB': const [
    VisaRoute(
      id: 'gb_skilled_worker',
      title: 'Skilled Worker Visa',
      goal: 'Local employment',
      bestFor: 'Professionals with an eligible job offer',
      difficulty: 'Hard',
      stayLength: 'Usually multi-year, tied to sponsorship',
      bestStay: '1+ years',
      longTermFriendly: true,
      workRights: 'Local work allowed with sponsor',
      usuallyNeeds: 'Sponsorship, eligible role, passport, supporting docs',
      notIdealFor: 'People moving speculatively without sponsor support',
      summary: 'This is the main long-stay work route for most expats moving to the UK.',
    ),
    VisaRoute(
      id: 'gb_student',
      title: 'Student Visa',
      goal: 'Study',
      bestFor: 'Applicants studying in the UK',
      difficulty: 'Medium',
      stayLength: 'Length of course plus limited additional time',
      bestStay: '1+ years',
      longTermFriendly: false,
      workRights: 'Limited work rights depending on conditions',
      usuallyNeeds: 'Course offer, funds, passport, student documents',
      notIdealFor: 'People seeking full-time unrestricted work immediately',
      summary: 'A structured pathway if you are entering education first.',
    ),
    VisaRoute(
      id: 'gb_family',
      title: 'Family Visa',
      goal: 'General',
      bestFor: 'Partners and family-based moves',
      difficulty: 'Medium-Hard',
      stayLength: 'Usually tied to family pathway conditions',
      bestStay: 'Permanent move',
      longTermFriendly: true,
      workRights: 'Can vary by route',
      usuallyNeeds: 'Relationship proof, financial evidence, passport, civil documents',
      notIdealFor: 'General relocation without family eligibility',
      summary: 'Relevant if your move is tied to a partner or close family member.',
    ),
  ],
};

class _HeroCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onChangeCountry;

  const _HeroCard({
    required this.title,
    required this.subtitle,
    required this.onChangeCountry,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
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
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: onChangeCountry,
            icon: const Icon(Icons.public),
            label: const Text('Change country'),
          ),
        ],
      ),
    );
  }
}

class _InputCard extends StatelessWidget {
  final String citizenshipRegion;
  final String stayLength;
  final String mainGoal;
  final ValueChanged<String> onCitizenshipChanged;
  final ValueChanged<String> onStayChanged;
  final ValueChanged<String> onGoalChanged;

  const _InputCard({
    required this.citizenshipRegion,
    required this.stayLength,
    required this.mainGoal,
    required this.onCitizenshipChanged,
    required this.onStayChanged,
    required this.onGoalChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: citizenshipRegion,
              decoration: const InputDecoration(
                labelText: 'You are from',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'EU/EEA', child: Text('EU / EEA')),
                DropdownMenuItem(value: 'UK', child: Text('United Kingdom')),
                DropdownMenuItem(value: 'US/CA/AU/NZ', child: Text('US / Canada / Australia / New Zealand')),
                DropdownMenuItem(value: 'Other', child: Text('Other')),
              ],
              onChanged: (v) {
                if (v != null) onCitizenshipChanged(v);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: stayLength,
              decoration: const InputDecoration(
                labelText: 'How long do you want to stay?',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Under 90 days', child: Text('Under 90 days')),
                DropdownMenuItem(value: '3–12 months', child: Text('3–12 months')),
                DropdownMenuItem(value: '1+ years', child: Text('1+ years')),
                DropdownMenuItem(value: 'Permanent move', child: Text('Permanent move')),
              ],
              onChanged: (v) {
                if (v != null) onStayChanged(v);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: mainGoal,
              decoration: const InputDecoration(
                labelText: 'Main reason for moving',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Remote work', child: Text('Remote work')),
                DropdownMenuItem(value: 'Local employment', child: Text('Local employment')),
                DropdownMenuItem(value: 'Study', child: Text('Study')),
                DropdownMenuItem(value: 'Retirement / passive income', child: Text('Retirement / passive income')),
                DropdownMenuItem(value: 'Permanent move', child: Text('Permanent move')),
              ],
              onChanged: (v) {
                if (v != null) onGoalChanged(v);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _BestMatchCard extends StatelessWidget {
  final RouteResult result;
  final String? officialUrl;

  const _BestMatchCard({
    required this.result,
    required this.officialUrl,
  });

  @override
  Widget build(BuildContext context) {
    final route = result.route;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best match for your answers',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              route.title,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              route.summary,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 14),
            const Text(
              'Why this matches',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            ...result.reasons.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• '),
                    Expanded(
                      child: Text(
                        r,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _DetailLine(label: 'Best for', value: route.bestFor),
            _DetailLine(label: 'Difficulty', value: route.difficulty),
            _DetailLine(label: 'Typical stay', value: route.stayLength),
            _DetailLine(label: 'Work rights', value: route.workRights),
            if (officialUrl != null) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => openExternalLink(context, officialUrl!),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open official visa info'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _VisaRouteCard extends StatelessWidget {
  final RouteResult result;
  final String? officialUrl;
  final bool compact;

  const _VisaRouteCard({
    required this.result,
    required this.officialUrl,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final route = result.route;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    route.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    route.notIdealFor,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    route.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    route.summary,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 14),
                  _DetailLine(label: 'Best for', value: route.bestFor),
                  _DetailLine(label: 'Difficulty', value: route.difficulty),
                  _DetailLine(label: 'Typical stay', value: route.stayLength),
                  _DetailLine(label: 'Work rights', value: route.workRights),
                  _DetailLine(label: 'Usually needs', value: route.usuallyNeeds),
                  _DetailLine(label: 'Not ideal for', value: route.notIdealFor),
                  if (officialUrl != null) ...[
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => openExternalLink(context, officialUrl!),
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Check official rules'),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
          ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;

  const _DetailLine({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style.copyWith(height: 1.4),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfficialLinkCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String url;

  const _OfficialLinkCard({
    required this.title,
    required this.subtitle,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: ListTile(
        leading: const Icon(Icons.account_balance_outlined),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => openExternalLink(context, url),
      ),
    );
  }
}

class _VisaNotesCard extends StatelessWidget {
  const _VisaNotesCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Visa rules can change quickly. Always confirm the latest official requirements before applying.',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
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
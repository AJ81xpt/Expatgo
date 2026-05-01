import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/countries.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final app = context.read<AppState>();
    _nameController = TextEditingController(text: app.displayName);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final app = context.read<AppState>();
    if (_nameController.text != app.displayName) {
      _nameController.text = app.displayName;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _showInfo(BuildContext context, String title, String message) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  message,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final displayName =
        app.displayName.trim().isEmpty ? 'Explorer' : app.displayName.trim();

    final savedCountries = countries
        .where((country) => app.savedCountryCodes.contains(country.code))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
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
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.82),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.person,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Current country: ${app.selectedCountry.name}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Your details',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Display name',
                      hintText: 'Enter your name',
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        await context
                            .read<AppState>()
                            .setDisplayName(_nameController.text.trim());

                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Profile updated'),
                          ),
                        );
                      },
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Saved countries',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          if (savedCountries.isEmpty)
            Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Start exploring countries and save your favourites here.',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            )
          else
            ...savedCountries.map(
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
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text('${country.region} • ${country.currencyCode}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.favorite),
                    onPressed: () async {
                      await context
                          .read<AppState>()
                          .toggleSavedCountry(country.code);
                    },
                  ),
                  onTap: () async {
                    await context.read<AppState>().setCountry(country);

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${country.name} selected')),
                    );
                  },
                ),
              ),
            ),

          const SizedBox(height: 24),

          Text(
            'About',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            child: const ListTile(
              leading: Icon(Icons.public),
              title: Text(
                'About Expatgo',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: Text(
                'Explore countries, compare lifestyles, and plan your move abroad with clarity.',
              ),
            ),
          ),

          Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            child: const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text(
                'Version',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: Text('1.0.0'),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Support',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Terms of service'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showInfo(
                      context,
                      'Terms of service',
                      'Expatgo provides general relocation guidance, country insights, and planning tools for informational purposes only.\n\n'
                          'We do not provide legal, immigration, tax, or financial advice. Users should always verify important decisions through official government sources or qualified professionals.\n\n'
                          'By using Expatgo, you agree that you are responsible for how you use the information provided.',
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Privacy policy'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showInfo(
                      context,
                      'Privacy policy',
                      'Expatgo stores your preferences, such as saved countries, selected country, profile name, and checklist progress, locally on your device to improve your experience.\n\n'
                          'We do not sell or share personal data.\n\n'
                          'At this stage, no personal data is transmitted to external servers. If future features expand this, the policy will be updated accordingly.',
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.email_outlined),
                  title: const Text('Contact support'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showInfo(
                      context,
                      'Contact support',
                      'For questions, feedback, or support, contact us at:\n\nsupport@expatgo.app\n\n'
                          'We aim to respond as soon as possible.',
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
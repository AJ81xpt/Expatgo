import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  static const String supportEmail = 'support@expatgo.app';

  Future<void> _openEmail({
    required BuildContext context,
    required String subject,
    required String body,
  }) async {
    final uri = Uri(
      scheme: 'mailto',
      path: supportEmail,
      queryParameters: {
        'subject': subject,
        'body': body,
      },
    );

    final ok = await launchUrl(uri);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open email app.')),
      );
    }
  }

  Future<void> _openWeb(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open: $url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [
                  scheme.primaryContainer,
                  scheme.secondaryContainer,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Help, feedback & legal',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Need help, spotted incorrect information, or want to suggest a feature? You can contact us here.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          _sectionTitle('Support'),
          _actionCard(
            context,
            icon: Icons.mail_outline,
            title: 'Contact support',
            subtitle: 'General questions or help',
            onTap: () => _openEmail(
              context: context,
              subject: 'Expatgo Support',
              body: 'Hi,\n\nI need help with:\n\n',
            ),
          ),
          _actionCard(
            context,
            icon: Icons.bug_report_outlined,
            title: 'Report a problem',
            subtitle: 'Tell us if something is broken or incorrect',
            onTap: () => _openEmail(
              context: context,
              subject: 'Bug Report - Expatgo',
              body:
                  'Hi,\n\nI would like to report a problem.\n\nCountry involved:\nScreen:\nWhat happened:\nExpected result:\n\n',
            ),
          ),
          _actionCard(
            context,
            icon: Icons.lightbulb_outline,
            title: 'Suggest a feature',
            subtitle: 'Share ideas for countries, tools, or improvements',
            onTap: () => _openEmail(
              context: context,
              subject: 'Feature Suggestion - Expatgo Life',
              body:
                  'Hi,\n\nI would like to suggest this feature:\n\nWhy it would help:\n\n',
            ),
          ),

          const SizedBox(height: 16),

          _sectionTitle('Legal'),
          _legalCard(
            context,
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            child: const Text(
              'Expatgo stores limited on-device preferences such as selected country, language, saved display settings, and checklist progress. We do not guarantee third-party source accuracy, and external links are opened outside the app.',
            ),
          ),
          _legalCard(
            context,
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            child: const Text(
              'Expatgo is an informational planning tool only. It does not provide legal, tax, immigration, financial, or safety advice. Users should verify all important information with official authorities before making relocation decisions.',
            ),
          ),
          _legalCard(
            context,
            icon: Icons.warning_amber_outlined,
            title: 'Disclaimer',
            child: const Text(
              'Country information, costs, visa notes, comparisons, and recommendations are provided for general guidance only. Prices may be outdated, estimates may vary by area and lifestyle, and visa rules can change at any time. Always confirm with official sources.',
            ),
          ),

          const SizedBox(height: 16),

          _sectionTitle('Contact'),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SelectableText(
                'Support email: $supportEmail',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),

          const SizedBox(height: 16),

          _sectionTitle('Useful next step'),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            color: scheme.surfaceContainerHighest,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'You can also use the Explore, Cost, Compare, and Advisor tools before contacting support.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: 18,
        ),
      ),
    );
  }

  Widget _actionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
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

  Widget _legalCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: scheme.primary),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
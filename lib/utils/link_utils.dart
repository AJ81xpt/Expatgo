import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openExternalLink(BuildContext context, String url) async {
  final cleaned = url.trim();

  final fixedUrl = cleaned.startsWith('http://') ||
          cleaned.startsWith('https://')
      ? cleaned
      : 'https://$cleaned';

  final uri = Uri.tryParse(fixedUrl);

  if (uri == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Invalid link')),
    );
    return;
  }

  final launched = await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  );

  if (!launched && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open: $fixedUrl')),
    );
  }
}
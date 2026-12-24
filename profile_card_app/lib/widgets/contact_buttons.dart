import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Signature for launching external URIs, injectable for unit/widget testing.
typedef UrlLaunchHandler = Future<bool> Function(Uri uri, {LaunchMode mode});

/// Action buttons for opening the user's email client and LinkedIn profile.
class ContactButtons extends StatelessWidget {
  const ContactButtons({
    super.key,
    required this.email,
    required this.emailSubject,
    required this.linkedInUrl,
    this.launchHandler,
  });

  final String email;
  final String emailSubject;
  final String linkedInUrl;
  final UrlLaunchHandler? launchHandler;

  Future<bool> _performLaunch(Uri uri, LaunchMode mode) {
    final handler = launchHandler;
    if (handler != null) {
      return handler(uri, mode: mode);
    }
    return launchUrl(uri, mode: mode);
  }

  Future<void> _openEmail(BuildContext context) async {
    final encodedSubject = Uri.encodeComponent(emailSubject);
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=$encodedSubject',
    );

    try {
      final launched = await _performLaunch(uri, LaunchMode.platformDefault);
      if (!launched && context.mounted) {
        _showError(context, 'No email app found to open $email.');
      }
    } catch (_) {
      if (context.mounted) {
        _showError(context, 'Unable to open email app.');
      }
    }
  }

  Future<void> _openLinkedIn(BuildContext context) async {
    final uri = Uri.tryParse(linkedInUrl);
    if (uri == null || !uri.hasScheme) {
      _showError(context, 'Invalid LinkedIn profile URL.');
      return;
    }

    try {
      final launched = await _performLaunch(
        uri,
        LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        _showError(context, 'Unable to open LinkedIn profile in browser.');
      }
    } catch (_) {
      if (context.mounted) {
        _showError(context, 'Unable to open LinkedIn profile in browser.');
      }
    }
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: () => _openEmail(context),
          icon: const Icon(Icons.email_outlined),
          label: const Text('Email Me'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _openLinkedIn(context),
          icon: const Icon(Icons.open_in_new_rounded),
          label: const Text('LinkedIn'),
        ),
      ],
    );
  }
}

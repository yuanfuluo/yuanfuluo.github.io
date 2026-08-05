import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens [url] in a new tab, surfacing a snackbar if the browser blocks it.
Future<void> openUrl(BuildContext context, String url) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final uri = Uri.parse(url);

  final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!launched && messenger != null) {
    messenger.showSnackBar(SnackBar(content: Text('Could not open $url')));
  }
}

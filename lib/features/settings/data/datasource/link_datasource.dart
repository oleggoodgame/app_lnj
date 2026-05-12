import 'package:url_launcher/url_launcher.dart';

class LinkDatasource {
  Future<void> openLink(String link) async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'oleggludyn09@gmail.com',
      queryParameters: {
        'subject': 'Bug Report',
        'body': 'Please describe the issue here.',
      },
    );

    if (!await canLaunchUrl(uri)) return;

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

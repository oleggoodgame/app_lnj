import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class YoutubeButton extends StatelessWidget {
  const YoutubeButton(this.url, {super.key});
  final String url;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final uri = Uri(scheme: 'mailto', path: url);

        if (!await canLaunchUrl(uri)) return;

        await launchUrl(uri, mode: LaunchMode.inAppWebView);
      },
      child: SizedBox(
        height: 100,
        width: 200,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.red.shade600,
            borderRadius: BorderRadius.all(Radius.circular(24)),
            border: BoxBorder.all(color: Colors.red.shade900, width: 2),
          ),
          child: Text(
            'ДИВИТИСЬ',
            style: GoogleFonts.pressStart2p(color: Colors.white),
          ),
        ),
      ),
    );
  }
}

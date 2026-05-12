import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget(this.icon, this.text, {super.key});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[900],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey.shade100, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: textStyleLower.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

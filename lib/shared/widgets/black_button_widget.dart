import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BlackButtonWidget extends StatelessWidget {
  final String text;

  final void Function() onPressed;

  const BlackButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 14),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueGrey.shade900,
          side: BorderSide(color: Colors.grey.shade900, width: 3),

          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.pressStart2p(color: Colors.white, fontSize: 20),
        ),
      ),
    );
  }
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GreenButtonWidget extends StatelessWidget {
  final String text;

  final void Function() onPressed;

  const GreenButtonWidget({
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
          backgroundColor: Colors.green,
          side: BorderSide(
            color: Colors.green.shade900,
            width: 3,
          ),

          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.pressStart2p(
            color: Colors.yellow,
            fontSize: 20,
            // decorationStyle: TextDecorationStyle
          ),
        ),
      ),
    );
  }
}

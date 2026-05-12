import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextOntapWidget extends StatelessWidget {
  const TextOntapWidget({required this.data, required this.onTap, super.key});
  final void Function() onTap;
  final String data;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(
        data,
        style: GoogleFonts.pressStart2p(
          color: Colors.white,
          fontSize: 28,
          // decorationStyle: TextDecorationStyle
        ),
      ),
    );
  }
}

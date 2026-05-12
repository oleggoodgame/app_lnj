import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SnackbarCustomInformationWidget {
  static SnackBar build(String message, IconData icon, Color color) {
    return SnackBar(
      padding: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 8),
          Text(message, style: GoogleFonts.abel(color: Colors.white)),
        ],
      ),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
    );
  }
}

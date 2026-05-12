import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomErrorSnackBar {
  static SnackBar build(String message) {
    return SnackBar(
      padding: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Text(message, style: GoogleFonts.abel(color: Colors.white)),
      backgroundColor: Colors.red,
      behavior: SnackBarBehavior.floating,
    );
  }
}
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SocailSettingsWidget extends StatelessWidget {
  const SocailSettingsWidget(
    this.color,
    this.icon, {
    required this.onTap,
    super.key,
  });
  final Color color;
  final FaIconData icon;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon.data, color: Colors.white, size: 22),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

@Deprecated('overwrite to MText')
class MTextError extends StatelessWidget {
  const MTextError({super.key, required this.text, this.isLight = false});

  final String text;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          color: MColors.red.l8, fontWeight: FontWeight.w100, fontSize: 12),
    );
  }
}

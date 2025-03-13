import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/utils/responsive_helpers.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

enum TitleLevel { xl, lg, md, sm }

@Deprecated('overwrite to MText & MTextHeading')
class MTextTitle extends StatelessWidget {
  final String text;
  final TitleLevel level;
  final Color? color;
  final double? lineHeight;

  const MTextTitle({
    super.key,
    required this.text,
    this.level = TitleLevel.lg,
    this.color,
    this.lineHeight,
  });

  @override
  Widget build(BuildContext context) {
    double setFontSize() {
      final responsive = ResponsiveHelpers();
      if (level == TitleLevel.lg) {
        return responsive.parse(w1: 22, w2: 18, w3: 16);
      }
      if (level == TitleLevel.md) {
        return responsive.parse(w1: 18, w2: 16, w3: 14);
      }
      if (level == TitleLevel.sm) {
        return responsive.parse(w1: 16, w2: 14, w3: 12);
      }

      return responsive.parse(w1: 28, w2: 24, w3: 20);
    }

    double setLineHeight() {
      double res = (setFontSize() + 2) / 10;
      return lineHeight ?? (res > 2 ? res - (res - 1).floor() : res);
    }

    return Text(
      text,
      style: TextStyle(
        color: color ?? (MColors.dark.l6),
        fontSize: setFontSize(),
        fontWeight: TitleLevel.xl == level ? FontWeight.w700 : FontWeight.w600,
        height: setLineHeight(),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/utils/responsive_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_title.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

@Deprecated('overwrite to MText')
class MTextSubTitle extends StatelessWidget {
  final String text;
  final Color? color;
  final TitleLevel level;
  final bool isBold;
  final bool useUnderscore;
  final TextAlign align;
  final double? lineHeight;

  const MTextSubTitle({
    super.key,
    required this.text,
    this.level = TitleLevel.lg,
    this.isBold = false,
    this.useUnderscore = false,
    this.align = TextAlign.left,
    this.color,
    this.lineHeight,
  });

  @override
  Widget build(BuildContext context) {
    double setFontSize() {
      final responsive = ResponsiveHelpers();
      if (level == TitleLevel.lg) {
        return responsive.parse(w1: 18, w2: 16, w3: 14);
      }
      if (level == TitleLevel.md) {
        return responsive.parse(w1: 16, w2: 14, w3: 12);
      }
      if (level == TitleLevel.sm) {
        return responsive.parse(w1: 14, w2: 12, w3: 10);
      }

      return responsive.parse(w1: 20, w2: 18, w3: 16);
    }

    double setLineHeight() {
      double res = (setFontSize() + 2) / 10;
      return lineHeight ?? (res > 2 ? res - (res - 1).floor() : res);
    }

    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        color: color ?? (isBold ? MColors.dark.l9 : MColors.dark.l3),
        fontSize: setFontSize(),
        fontWeight: FontWeight.w400,
        decoration: useUnderscore ? TextDecoration.underline : null,
        height: setLineHeight(),
      ),
    );
  }
}

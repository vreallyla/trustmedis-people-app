import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class MText extends StatelessWidget {
  const MText({
    super.key,
    this.level = MTextLevel.md,
    this.align = TextAlign.left,
    this.color,
    this.isBold = false,
    this.isUpper = false,
    this.useUnderscore = false,
    this.isElipsis = false,
    required this.text,
    this.maxLines,
  });

  final MTextLevel level;
  final TextAlign align;
  final Color? color;
  final bool isBold;
  final bool isUpper;
  final bool useUnderscore;
  final bool isElipsis;
  final String text;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      isUpper ? text.toUpperCase() : text,
      textAlign: align,
      maxLines: maxLines,
      style: TextStyle(
        color: color ?? typographyDefaultColor,
        fontWeight: isBold || isUpper
            ? FontWeight.w600
            : level == MTextLevel.xxs
                ? FontWeight.w500
                : FontWeight.normal,
        height: textProperties.data[level]!.lineHeight,
        fontSize: textProperties.data[level]!.fontSize,
        overflow: isElipsis ? TextOverflow.ellipsis : TextOverflow.clip,
        decoration: useUnderscore ? TextDecoration.underline : null,
      ),
    );
  }
}

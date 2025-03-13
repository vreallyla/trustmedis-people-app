import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_heading_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class MTextHeading extends StatelessWidget {
  const MTextHeading({
    super.key,
    this.level = MTextHeadingLevel.l6,
    this.color,
    required this.text,
  });

  final MTextHeadingLevel level;
  final Color? color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? typographyDefaultColor,
        fontWeight: headingProperties.data[level]!.fontWeight,
        height: headingProperties.data[level]!.lineHeight,
        fontSize: headingProperties.data[level]!.fontSize,
      ),
    );
  }
}

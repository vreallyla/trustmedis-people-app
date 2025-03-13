import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class TTitleCommon extends StatelessWidget {
  const TTitleCommon({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return MSpacing(
      level: SpacingLevel.l2,
      symmetric: MSpacingType.vertical,
      child: Container(
        decoration: const BoxDecoration(color: Colors.white),
        alignment: Alignment.center,
        child: MText(
          text: text,
          isBold: true,
          level: MTextLevel.sm,
          color: typographyDefaultColor,
        ),
      ),
    );
  }
}

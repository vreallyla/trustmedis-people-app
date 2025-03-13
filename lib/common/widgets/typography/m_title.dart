import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class MTitle extends StatelessWidget {
  const MTitle({super.key, required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return MSpacing(
      level: SpacingLevel.l2,
      symmetric: MSpacingType.vertical,
      child: MText(
        text: value,
        level: MTextLevel.md,
        color: typographyDefaultColor,
        isBold: true,
      ),
    );
  }
}

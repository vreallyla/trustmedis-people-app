import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class MTextInputPreview extends StatelessWidget {
  const MTextInputPreview({
    super.key,
    required this.label,
    required this.value,
    this.color,
    this.withHr = false,
  });

  final String label;
  final String value;
  final Color? color;
  final bool? withHr;

  @override
  Widget build(BuildContext context) {
    return MSpacingSide(
      bottomLevel: withHr == true ? SpacingLevel.l2 : SpacingLevel.l3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MText(
            color: MColors.dark.l5,
            level: MTextLevel.xs,
            text: label,
          ),
          const MSpacingGap(),
          MText(
            color: color ?? MColors.dark.l9,
            level: MTextLevel.sm,
            isBold: true,
            text: value,
          ),
          if (withHr == true)
            MSpacingSide(
              topLevel: SpacingLevel.l2,
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(width: 1, color: MColors.grey.l2),
                  ),
                ),
                width: double.infinity,
              ),
            )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class TApprocalCommonBottomSheet extends StatelessWidget {
  const TApprocalCommonBottomSheet({super.key, required this.comment});

  final String comment;

  @override
  Widget build(BuildContext context) {
    return ButtomSheetCavas(
      title: 'Comment',
      height: 210,
      child: Column(
        children: [
          MSpacing(
            level: SpacingLevel.l2,
            symmetric: MSpacingType.vertical,
            child: Container(
              height: 82,
              width: double.infinity,
              decoration: BoxDecoration(color: MColors.grey.l1),
              child: SingleChildScrollView(
                child: MSpacing(
                  level: SpacingLevel.l2,
                  child: MText(
                    text: comment,
                  ),
                ),
              ),
            ),
          ),
          const MSpacingGap(
            level: SpacingLevel.l3,
          ),
          ButtonPrimary(
            textButton: 'Close',
            onPressed: Get.back,
            isSoft: true,
            width: double.infinity,
          )
        ],
      ),
    );
  }
}

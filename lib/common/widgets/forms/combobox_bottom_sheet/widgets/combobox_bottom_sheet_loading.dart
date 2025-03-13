import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ComboBoxBottomSheetLoading extends StatelessWidget {
  const ComboBoxBottomSheetLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: MSpacingSide(
        bottomLevel: SpacingLevel.l2,
        child: Row(
          children: [
            Container(
              color: Colors.red,
              height: 26,
              width: 26,
            ),
            const MSpacingGap(
              symmetric: MSpacingType.horizontal,
              level: SpacingLevel.l2,
            ),
            Expanded(
              child: Container(
                color: Colors.red,
                height: 20,
                width: double.infinity,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CardRowDetail extends StatelessWidget {
  const CardRowDetail({
    super.key,
    required this.label,
    this.value,
    this.child,
    this.withDivider = true,
  });

  final String label;
  final String? value;
  final Widget? child;
  final bool? withDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Skeleton.replace(
          replace: true,
          replacement: Bone.text(
            words: Random.secure().nextInt(3) + 1,
            fontSize: 10,
          ),
          child: MText(
            text: label,
            level: MTextLevel.xs,
          ),
        ),

        // GAP
        const MSpacingGap(
          level: SpacingLevel.l0,
        ),

        if (value is String || (value == null && child == null))
          Skeleton.replace(
            replace: true,
            replacement: Bone.text(
              words: Random.secure().nextInt(2) + 3,
              fontSize: 10,
            ),
            child: MText(
              text: value ?? '-',
              level: MTextLevel.xs,
              isBold: true,
            ),
          ),

        if (child != null)
          Skeleton.replace(
            replace: true,
            replacement: Bone.text(
              words: Random.secure().nextInt(2) + 2,
              fontSize: 10,
            ),
            child: child!,
          ),

        if (withDivider == true)
          const MSpacingGap(
            level: SpacingLevel.l0,
          ),

        if (withDivider == true) const Divider(),

        if (withDivider == true)
          const MSpacingGap(
            level: SpacingLevel.l0,
          ),
      ],
    );
  }
}

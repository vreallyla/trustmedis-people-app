import 'dart:math';

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Text2RowArray extends StatelessWidget {
  const Text2RowArray({
    super.key,
    required this.title,
    this.values = const [],
    this.isLoading = false,
  });

  final String title;
  final List<String?> values;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return MSpacing(
      level: SpacingLevel.l1,
      symmetric: MSpacingType.vertical,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Skeleton.replace(
            replacement: Bone.text(words: Random.secure().nextInt(2) + 2),
            child: MText(
              text: title,
              level: MTextLevel.xs,
              color: MColors.dark.l5,
            ),
          ),
          const MSpacingGap(
            level: SpacingLevel.l1,
          ),
          ...values
              .map(
                (e) => Column(
                  children: [
                    Skeleton.replace(
                      replacement:
                          Bone.text(words: Random.secure().nextInt(2) + 4),
                      child: MText(
                        text: e ?? '-',
                        level: MTextLevel.sm,
                        color: typographyDefaultColor,
                        isBold: true,
                        maxLines: 1,
                      ),
                    ),
                    const MSpacingGap(
                      level: SpacingLevel.l0,
                    ),
                  ],
                ),
              )
              .toList(),
          // const MSpacingGap(
          //   level: SpacingLevel.l0,
          // ),
        ],
      ),
    );
  }
}

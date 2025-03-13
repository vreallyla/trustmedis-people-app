import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_row_detail_with_multiple_cols_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CardRowDetailWithMultiple extends StatelessWidget {
  const CardRowDetailWithMultiple({
    super.key,
    required this.colData,
    this.withDivider = true,
  });

  final List<CardRowDetailWithMultipleColsModel> colData;
  final bool? withDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: colData.mapIndexed((i, dt) {
            return Expanded(
              child: Row(
                children: [
                  if (i > 0)
                    const MSpacingGap(
                      level: SpacingLevel.l2,
                      symmetric: MSpacingType.horizontal,
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Skeleton.replace(
                          replace: true,
                          replacement: Bone.text(
                            words: Random.secure().nextInt(3) + 1,
                            fontSize: 10,
                          ),
                          child: MText(
                            text: dt.label,
                            level: MTextLevel.xs,
                          ),
                        ),

                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l0,
                        ),

                        if (dt.value is String ||
                            (dt.value == null && dt.child == null))
                          Skeleton.replace(
                            replace: true,
                            replacement: Bone.text(
                              words: Random.secure().nextInt(2) + 3,
                              fontSize: 10,
                            ),
                            child: MText(
                              text: dt.value ?? '-',
                              level: MTextLevel.xs,
                              isBold: true,
                              color: dt.valueColor ?? Colors.black,
                            ),
                          ),

                        if (dt.child != null)
                          Skeleton.replace(
                            replace: true,
                            replacement: Bone.text(
                              words: Random.secure().nextInt(2) + 2,
                              fontSize: 10,
                            ),
                            child: dt.child!,
                          ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }).toList(),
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

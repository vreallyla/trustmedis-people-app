import 'dart:math';

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

final List<Color> headVariantGreen = [MColors.secondary.l6, MColors.secondary.l6];
final List<Color> headVariantBlue = [MColors.primary.l6, MColors.primary.l6];
final List<Color> headVariantGrey = [MColors.grey.l6, MColors.grey.l4];
final List<Color> headVariantTosca = [
  const Color(0xFF15AABF),
  const Color(0xFF38D9A9),
];

class CardWithHead extends StatelessWidget {
  const CardWithHead(
      {super.key,
      required this.child,
      required this.title,
      this.titleBgGradients = const [],
      this.contentBgColor});

  final Widget child;
  final String title;
  final List<Color>? titleBgGradients;
  final Color? contentBgColor;

  @override
  Widget build(BuildContext context) {
    final List<Color> colorGradients = titleBgGradients!.isNotEmpty
        ? titleBgGradients!
        : [MColors.secondary.l7, MColors.secondary.l6];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(spacingList[SpacingLevel.l2]!),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: colorGradients,
        ),
      ),
      child: Column(
        children: [
          // START TITLE SECTION ---------------------------------------------
          Container(
            alignment: Alignment.topLeft,
            padding: EdgeInsets.symmetric(
              horizontal: spacingList[SpacingLevel.l2]!,
              vertical: spacingList[SpacingLevel.l1_5]!,
            ),
            child: Skeleton.replace(
              replacement: Bone.text(
                words: Random.secure().nextInt(3) + 2,
                style: const TextStyle(fontSize: 14),
              ),
              replace: true,
              child: MText(
                text: title,
                color: Colors.white,
                isBold: true,
              ),
            ),
          ),
          // END TITLE SECTION -----------------------------------------------

          // START CONTENT SECTION ---------------------------------------------
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(spacingList[SpacingLevel.l2]!),
              color: Colors.white,
            ),
            child: MSpacing(level: SpacingLevel.l2, child: child),
          )
          // END CONTENT SECTION -----------------------------------------------
        ],
      ),
    );
  }
}

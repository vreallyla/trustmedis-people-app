import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class CardSingleNotification extends StatelessWidget {
  const CardSingleNotification({
    super.key,
    required this.iconSvg,
    required this.title,
    required this.subtitle,
  });

  final String iconSvg;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(spacingList[SpacingLevel.l2]!),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(spacingList[SpacingLevel.l2]!),
      ),
      child: Row(
        children: [
          SvgPicture.asset(iconSvg),
          const MSpacingGap(
            level: SpacingLevel.l1_5,
            symmetric: MSpacingType.horizontal,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MText(
                  text: title,
                  level: MTextLevel.xs,
                  color: typographyMiddleColor,
                  isBold: true,
                  isElipsis: true,
                  maxLines: 1,
                ),

                // GAP
                const MSpacingGap(
                  level: SpacingLevel.l0,
                ),

                MText(
                  text: subtitle,
                  color: typographyLightColor,
                  level: MTextLevel.xs,
                  isElipsis: true,
                  maxLines: 1,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BadgeSmall extends StatelessWidget {
  const BadgeSmall({
    super.key,
    required this.text,
    this.imgUrl,
    this.textColor,
    this.bgColor,
  });

  final String text;
  final String? imgUrl;
  final Color? textColor;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(
            Radius.circular(4),
          ),
          color: bgColor,
        ),
        child: MSpacingSide(
          leftLevel: SpacingLevel.l1,
          rightLevel: SpacingLevel.l1,
          topLevel: SpacingLevel.l0_5,
          bottomLevel: SpacingLevel.l0_5,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (imgUrl != null) SvgPicture.asset(imgUrl!),
              if (imgUrl != null)
                const SizedBox(
                  width: 8,
                ),
              MText(
                text: text,
                level: MTextLevel.xxs,
                color: textColor,
                isBold: true,
                isElipsis: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

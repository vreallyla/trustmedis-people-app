import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BadgeBasic extends StatelessWidget {
  const BadgeBasic(
      {super.key,
      required this.text,
      this.imgUrl,
      this.textColor,
      this.bgColor,
      this.width = 120});

  final String text;
  final String? imgUrl;
  final Color? textColor;
  final Color? bgColor;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
      width: width,
      height: 30,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(
            Radius.circular(4),
          ),
          color: bgColor,
        ),
        child: MSpacingSide(
          leftLevel: SpacingLevel.l0,
          rightLevel: SpacingLevel.l0,
          topLevel: SpacingLevel.l1,
          bottomLevel: SpacingLevel.l1,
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
                level: MTextLevel.xs,
                color: textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

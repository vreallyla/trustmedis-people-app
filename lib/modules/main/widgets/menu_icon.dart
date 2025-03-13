import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class MenuIcon extends StatelessWidget {
  const MenuIcon({
    super.key,
    this.isActive = false,
    required this.title,
    required this.imgIcon,
    this.imgIconActive,
  });

  final bool isActive;
  final String title;
  final String imgIcon;
  final String? imgIconActive;

  @override
  Widget build(BuildContext context) {
    Color textColor() {
      return isActive ? MColors.blueIHC.l6 : MColors.grey.l5;
    }

    return Padding(
      padding: const EdgeInsets.only(left: 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            isActive && imgIconActive != null ? imgIconActive! : imgIcon,
            width: 24,
            height: 24,
          ),

          // GAP
          const MSpacingGap(
            level: SpacingLevel.l0,
          ),

          MText(
            text: title,
            level: MTextLevel.xs,
            color: textColor(),
          )
        ],
      ),
    );
  }
}

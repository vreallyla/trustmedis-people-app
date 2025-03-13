import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 28,
      color: MColors.grey.l0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(Assets.iconIntruction),
          const MSpacingGap(
            symmetric: MSpacingType.horizontal,
            level: SpacingLevel.l0,
          ),
          MText(
            text: 'Dengan masuk, anda setuju dengan',
            color: MColors.grey.l6,
            level: MTextLevel.xs,
          ),
          const MSpacingGap(
            symmetric: MSpacingType.horizontal,
            level: SpacingLevel.l0,
          ),
          TextButton(
            onPressed: DialogHelpers().commingSoon,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
            ),
            child: MText(
              text: 'Terms & Condition',
              color: MColors.grey.l6,
              level: MTextLevel.xs,
              useUnderscore: true,
            ),
          )
        ],
      ),
    );
  }
}

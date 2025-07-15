import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/models/branch_model.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_glass.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HomeHeadBranchInfo extends StatelessWidget {
  const HomeHeadBranchInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.find<AuthCredentialController>();

    return CardGlass(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: spacingList[SpacingLevel.l2]!,
          vertical: spacingList[SpacingLevel.l1]!,
        ),
        decoration: BoxDecoration(
          color: MColors.blueIHC.l3.withAlpha((0.30 * 255).toInt()),
          borderRadius: BorderRadius.circular(100),
          border: Border(
            top: BorderSide(
              width: 2,
              color: Colors.white.withAlpha((0.3 * 255).toInt()),
            ),
          ),
        ),
        child: Row(
          children: [
            // START ICON ---------------------------------------------
            SvgPicture.asset(
              Assets.iconPinWhite,
            ),
            // END ICON -----------------------------------------------

            // START GAP ---------------------------------------------
            const MSpacingGap(
              symmetric: MSpacingType.horizontal,
            ),
            // END GAP -----------------------------------------------

            // START TEXT BRANCH ---------------------------------------------
            Obx(
              () => MText(
                text: BranchModel().getLabel(authC.vars.value.branch),
                level: MTextLevel.xs,
                color: Colors.white,
                isBold: true,
              ),
            ),
            // END TEXT BRANCH -----------------------------------------------
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/images/image_profile_home.dart';

import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';

import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/widget/home_header_checkin_action.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/widget/home_header_branch_info.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HomeSliverHeader extends StatelessWidget {
  const HomeSliverHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // START BG GRADIENT -----------------------------------
        Container(
          width: double.infinity,
          height: 396,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [const Color(0xFF485DD5), MColors.primary.l6],
            ),
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: Opacity(
            opacity: 0.2,
            child: SvgPicture.asset(
              Assets.logoBg1,
            ),
          ),
        ),
        Positioned(
          top: 130,
          right: 0,
          child: Opacity(
            opacity: 0.2,
            child: SvgPicture.asset(
              Assets.logoBg2,
            ),
          ),
        ),
        // END BG GRADIENT -----------------------------------

        // START CONTENT ---------------------------------------------
        MSpacing(
          level: SpacingLevel.l2,
          symmetric: MSpacingType.horizontal,
          child: Column(
            children: [
              // START GAP ---------------------------------------------
              const MSpacingGap(
                level: SpacingLevel.l4,
              ),
              // END GAP -----------------------------------------------

              // START LINE 1 ---------------------------------------------
              Row(
                children: [
                  const Expanded(child: ImageProfileHome()),
                  ButtonIcon(
                    onPressed: () => Get.toNamed(RouteKeys().notifications),
                    imgUrl: Assets.iconBell,
                    isRound: true,
                    bg: Colors.white,
                  )
                ],
              ),
              // END LINE 1 -----------------------------------------------

              // START GAP ---------------------------------------------
              const MSpacingGap(
                level: SpacingLevel.l2,
              ),
              // END GAP -----------------------------------------------

              // START LINE 2 : BRANCH INFO ---------------------------------------------
              const HomeHeadBranchInfo(),
              // END LINE 2 : BRANCH INFO -----------------------------------------------

              // START GAP ---------------------------------------------
              const MSpacingGap(
                level: SpacingLevel.l2,
              ),
              // END GAP -----------------------------------------------

              // START LINE 3 ATTENDANCE ---------------------------------------------
              const HomeHeadCheckinAction()
              // END LINE 3 ATTENDANCE -----------------------------------------------
            ],
          ),
        ),
        // END CONTENT ---------------------------------------------

        // START HR BORDER ---------------------------------------------
        Positioned(
          bottom: 0,
          left: 0,
          child: Container(
            height: 16,
            width: Get.width,
            decoration: BoxDecoration(
              color: MColors.grey.l1,
              border: Border.all(color: Colors.white),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20.0),
              ),
            ),
          ),
        ),
        // END HR BORDER -----------------------------------------------
      ],
    );
  }
}

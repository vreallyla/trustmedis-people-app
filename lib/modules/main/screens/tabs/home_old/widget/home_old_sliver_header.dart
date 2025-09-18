import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/widget/home_old_checkin_action.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HomeSliverHeader extends StatelessWidget {
  const HomeSliverHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: const Color(0xFF071B49),
      actions: [
        MSpacingSide(
          rightLevel: SpacingLevel.l2,
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: ButtonIcon(
              onPressed: () => Get.toNamed(RouteKeys().notifications),
              imgUrl: Assets.iconBell,
              isRound: true,
              bg: Colors.white,
            ),
          ),
        ),
      ],
      pinned: true,
      snap: false,
      floating: false,
      expandedHeight: 368.0,
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Stack(
            children: [
              // START BG GRADIENT -----------------------------------
              Container(
                width: double.infinity,
                height: 368,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      MColors.primary.l5,
                      MColors.primary.l8,
                      // background: linear-gradient(180deg, #18457F 0%, #071B49 100%);
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: SvgPicture.asset(
                  Assets.logoBg,
                  width: 300,
                ),
              ),
              // END BG GRADIENT -----------------------------------

              // START LOGO -----------------------------------
              MSpacingSide(
                leftLevel: SpacingLevel.l2,
                topLevel: SpacingLevel.l2,
                child: SvgPicture.asset(
                  Assets.logo,
                  width: 120,
                ),
              ),
              // END LOGO -----------------------------------

              // START CARD CHECKIN -----------------------------------
              const HomeCheckinAction(),
              // END CARD CHECKIN -----------------------------------
            ],
          ),
        ),
      ),
    );
  }
}

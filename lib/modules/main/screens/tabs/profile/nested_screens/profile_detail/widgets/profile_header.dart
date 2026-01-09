import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_heading.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_heading_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/profile_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.find<AuthCredentialController>();
    final profileC = Get.find<ProfileController>();

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // IMAGE BG
        SizedBox(
          height: 332,
          width: double.infinity,
          child: Obx(() => authC.vars.value.photo == null
              ? SizedBox(
                  width: double.infinity,
                  height: 332,
                  child: Image.asset(
                    Assets.noImage,
                    fit: BoxFit.cover,
                  ),
                )
              : ImageNetwork(
                  imageUrl: authC.vars.value.photo!,
                  fit: BoxFit.cover,
                )),
        ),

        // NAME & HEADER
        SizedBox(
          height: 332,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 5.0,
                        sigmaY: 5.0,
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 52,
                        decoration: BoxDecoration(
                          color: MColors.grey.l6.withAlpha((0.4 * 255).toInt()),
                        ),
                        child: MSpacingSide(
                          topLevel: SpacingLevel.l1,
                          rightLevel: SpacingLevel.l2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                  onPressed: Get.back,
                                  icon: IconifyIcon(
                                      icon: 'tabler:chevron-left',
                                      size: 24,
                                      color: Colors.white)),
                              ButtonIcon(
                                onPressed: () =>
                                    profileC.openProfilePhotoBottomSheet(),
                                iconHeight: 32,
                                iconWidth: 32,
                                imgUrl: Assets.iconCamera,
                                isRound: true,
                                hasBorder: false,
                                bg: Colors.transparent,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 5.0,
                    sigmaY: 5.0,
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    color: MColors.grey.l6.withAlpha((0.4 * 255).toInt()),
                    width: double.infinity,
                    height: 70.0,
                    child: Obx(
                      () => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MTextHeading(
                            text: authC.vars.value.employeeName ?? 'noname',
                            color: Colors.white,
                            level: MTextHeadingLevel.l4,
                          ),
                          MText(
                            text: authC.vars.value.email ?? 'noemail',
                            level: MTextLevel.sm,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

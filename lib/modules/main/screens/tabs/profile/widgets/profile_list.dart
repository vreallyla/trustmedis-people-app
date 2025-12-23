import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
// import 'package:salesiq_mobilisten/salesiq_mobilisten.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/models/dialog_confirm_model.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/profile_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ProfileList extends StatelessWidget {
  const ProfileList({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileController>();

    final keys = RouteKeys();

    return Container(
      color: Colors.white,
      child: MSpacingSide(
        leftLevel: SpacingLevel.l2,
        rightLevel: SpacingLevel.l2,
        bottomLevel: SpacingLevel.l2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // START ACCOUNT ---------------------------------------
            const MSpacingSide(
              topLevel: SpacingLevel.l2,
              bottomLevel: SpacingLevel.l1,
              child: MText(
                text: 'Profil Saya',
                level: MTextLevel.sm,
                isBold: true,
              ),
            ),

            // const MSpacingGap(level: SpacingLevel.l0),
            ButtonCard(
              onPressed: () => Get.toNamed(keys.profilePreview),
              title: 'Data Diri',
              imageUrl: Assets.profileMenuProfile,
              imageBg: MColors.blue.l0,
              imageType: ButtonCardType.assetSvg,
              hasHr: true,
              hasChevron: true,
            ),
            ButtonCard(
              onPressed: ErrorHelpers().toComingSoon,
              title: 'Pengaturan',
              imageUrl: Assets.profileMenuSetting,
              imageBg: MColors.secondary.l1,
              imageType: ButtonCardType.assetSvg,
              hasHr: true,
              hasChevron: true,
            ),
            // END ACCOUNT -----------------------------------------

            // START ACCOUNT ---------------------------------------
            const MSpacingSide(
              topLevel: SpacingLevel.l2,
              bottomLevel: SpacingLevel.l1,
              child: MText(
                text: 'Help',
                level: MTextLevel.sm,
                isBold: true,
              ),
            ),
            if (dotenv.env['ZOHO_SALESIQ_APP_KEY'] != null &&
                dotenv.env['ZOHO_SALESIQ_ACCESS_KEY'] != null)
              ButtonCard(
                title: 'Pusat Bantuan',
                imageUrl: Assets.profileMenuHelp,
                imageBg: MColors.indigo.l0,
                imageType: ButtonCardType.assetSvg,
                hasHr: true,
                hasChevron: true,
                onPressed: () {
// TODO: ENABLE WHEN USING IOS ZOHO SALESIQ SDK
                  ErrorHelpers().toComingSoon();

                  // ZohoSalesIQ.setVisitorName(
                  //     c.authC.vars.value.employeeName ?? '');
                  // ZohoSalesIQ.setVisitorEmail(c.authC.vars.value.email ?? '');
                  // ZohoSalesIQ.show();
                },
              )
            else
              ButtonCard(
                title: 'Pusat Bantuan',
                imageUrl: Assets.profileMenuHelp,
                imageBg: MColors.indigo.l0,
                imageType: ButtonCardType.assetSvg,
                hasHr: true,
                hasChevron: true,
                onPressed: () {
                  ErrorHelpers().toComingSoon();
                },
              ),

            ButtonCard(
              title: 'Keluar',
              imageUrl: Assets.profileMenuLogout,
              imageBg: MColors.red.l0,
              imageType: ButtonCardType.assetSvg,
              hasHr: true,
              onPressed: () {
                DialogHelpers().confirm(
                  DialogConfirmModel(
                    message: 'Are you sure to logout?',
                    onConfirmed: c.logout,
                    isDanger: true,
                  ),
                );
              },
            ),

            // END HELP -----------------------------------------
          ],
        ),
      ),
    );
  }
}

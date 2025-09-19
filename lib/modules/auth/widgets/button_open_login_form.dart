import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth/controllers/auth_controller.dart';

class ButtonOpenLoginForm extends StatelessWidget {
  const ButtonOpenLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();

    return Obx(
      () => MSpacing(
        symmetric: MSpacingType.horizontal,
        level: SpacingLevel.l2,
        child: Container(
          color: Colors.white,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // GAP SPACE
                const MSpacingGap(
                  level: SpacingLevel.l5,
                ),

                // LOGIN BUTTON
                ButtonPrimary(
                  onPressed: () {
                    if (!c.isLoadedTnC.value) {
                      return;
                    }

                    if (c.isRedirectToTnCPage.value) {
                      Get.toNamed(RouteKeys().authTnC);
                    } else {
                      Get.toNamed(RouteKeys().authLogin);
                    }
                  },
                  textButton: !c.isLoadedTnC.value ? 'Memuat...' : 'Masuk',
                  isDisabled: !c.isLoadedTnC.value,
                  withIcon: c.isLoadedTnC.value,
                  width: double.infinity,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

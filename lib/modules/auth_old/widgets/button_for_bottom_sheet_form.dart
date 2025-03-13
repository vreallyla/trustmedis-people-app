import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth_old/controllers/auth_controller.dart';

class ButtonForBottomSheetForm extends StatelessWidget {
  const ButtonForBottomSheetForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return MSpacing(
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
                onPressed: controller.showLoginBotomSheet,
                textButton: 'Masuk',
                width: double.infinity,
              ),

              // // GAP SPACE
              // const MSpacingGap(
              //   level: SpacingLevel.l2,
              // ),

              // // FORGOT PASSWORD BUTTON
              // ButtonBorder(
              //   width: double.infinity,
              //   onPressed: controller.showForgotPasswordBotomSheet,
              //   textButton: 'Lupa Kata Sandi?',
              // )
            ],
          ),
        ),
      ),
    );
  }
}

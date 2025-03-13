import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth_old/controllers/auth_controller.dart';
import 'package:trustmedis_careezy/modules/auth_old/widgets/auth_footer.dart';
import 'package:trustmedis_careezy/modules/auth_old/widgets/button_for_bottom_sheet_form.dart';
import 'package:trustmedis_careezy/modules/auth_old/widgets/onboarding_carousel_desc.dart';
import 'package:trustmedis_careezy/modules/auth_old/widgets/onboarding_carousel_slide.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(AuthController());

    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: const Column(
            children: [
              Expanded(
                  child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    // CAROUSEL IMAGE SLIDE
                    OnboardingCarouselSlide(),

                    // GAP
                    MSpacingGap(
                      level: SpacingLevel.l3,
                    ),

                    // CAROUSEL TEXT DESC
                    OnboardingCarouselDesc(),

                    // BUTTON TRIGGER: BOTTOM SHEET FORM
                    ButtonForBottomSheetForm(),
                  ],
                ),
              )),

              // FOOTER: TERM & CONDITION
              AuthFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

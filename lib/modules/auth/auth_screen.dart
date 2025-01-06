import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/modules/auth/controllers/auth_controller.dart';
import 'package:simfonia_hcis/modules/auth/widgets/auth_footer.dart';
import 'package:simfonia_hcis/modules/auth/widgets/button_open_login_form.dart';
import 'package:simfonia_hcis/modules/auth/widgets/onboarding_carousel_desc.dart';
import 'package:simfonia_hcis/modules/auth/widgets/onboarding_carousel_slide.dart';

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

                    // BUTTON TRIGGER: LOGIN FORM
                    ButtonOpenLoginForm(),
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

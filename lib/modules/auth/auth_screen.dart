import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/auth/controllers/auth_controller.dart';
import 'package:trustmedis_careezy/modules/auth/widgets/auth_footer.dart';
import 'package:trustmedis_careezy/modules/auth/widgets/button_open_login_form.dart';
import 'package:trustmedis_careezy/modules/auth/widgets/onboarding_carousel_desc.dart';
import 'package:trustmedis_careezy/modules/auth/widgets/onboarding_carousel_slide.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(AuthController());

    return Scaffold(
      body: Stack(
        children: [
          const OnboardingCarouselSlide(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Container(
                margin: const EdgeInsets.only(
                    bottom: 140), // Adjust for floating effect
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    OnboardingCarouselDesc(),

                    // BUTTON TRIGGER: LOGIN FORM
                    ButtonOpenLoginForm(),
                  ],
                ),
              ),
            ),
          ),
          const Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: AuthFooter(),
          )
        ],
      ),
      // body: SafeArea(
      //   child: Container(
      //     color: Colors.white,
      //     child: Column(
      //       children: [
      //         Expanded(
      //           child: SingleChildScrollView(
      //             scrollDirection: Axis.vertical,
      //             child: Column(
      //               children: [

      //                 // CAROUSEL IMAGE SLIDE

      //                 // GAP
      //                 // const MSpacingGap(
      //                 //   level: SpacingLevel.l3,
      //                 // ),
      //               ],
      //             ),
      //           ),
      //         ),
      //         // CAROUSEL TEXT DESC

      //         // FOOTER: TERM & CONDITION
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}

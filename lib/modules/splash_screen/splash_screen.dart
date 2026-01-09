import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<SplashScreenController>();
    return Scaffold(
      appBar: Platform.isIOS
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(0),
              child: AppBar(
                systemOverlayStyle: const SystemUiOverlayStyle(
                  // Status bar color
                  statusBarColor: Colors.white,
                  statusBarIconBrightness: Brightness.dark,
                ),
              ),
            ),

      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        bottom: Platform.isIOS ? false : true,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                Assets.overlaySplash,
                fit: BoxFit.cover,
              ),
            ),
            Obx(
              () => AnimatedOpacity(
                opacity: c.switchFade.value,
                duration: c.fadeTime,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Center(
                        child: MSpacingSide(
                          topLevel: SpacingLevel.l12,
                          child: SvgPicture.asset(
                            Assets.logoSplashScreen,
                            width: Get.width * 0.35,
                          ),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 16.0),
                      child: Text(
                        'Powered by Trustmedis',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // body: SingleChildScrollView(
      //   scrollDirection: Axis.vertical,
      //   child: Obx(
      //     () => AnimatedOpacity(
      //       opacity: _.switchFade.value,
      //       duration: _.fadeTime,
      //       child: SizedBox(
      //         width: double.infinity,
      //         height: Get.height,
      //         child: Column(
      //           children: [
      //             Expanded(
      //               child: Center(
      //                 child: MSpacingSide(
      //                   topLevel: SpacingLevel.l8,
      //                   child: SvgPicture.asset(
      //                     Assets.logoSplashScreen,
      //                     width: Get.width * 0.35,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //             SvgPicture.asset(
      //               Assets.splashLine1,
      //               width: Get.width,
      //             ),
      //           ],
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/modules/auth/auth_vars.dart';
import 'package:trustmedis_careezy/modules/auth/controllers/auth_controller.dart';

class OnboardingCarouselDesc extends StatelessWidget {
  const OnboardingCarouselDesc({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    final carouselData = AuthVars.onboardingCarousel;

    return MSpacing(
        symmetric: MSpacingType.horizontal,
        level: SpacingLevel.l2,
        child: Obx(
          () => Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                carouselData[controller.onboardingCarouselIndex.value]
                    .imageAsset,
              ),
              const MSpacingGap(
                level: SpacingLevel.l4,
              ),
              MText(
                text: carouselData[controller.onboardingCarouselIndex.value]
                    .title,
                level: MTextLevel.xl,
                isBold: true,
              ),
              const MSpacingGap(),
              MText(
                text: carouselData[controller.onboardingCarouselIndex.value]
                    .detail,
                level: MTextLevel.md,
                color: typographyLightColor,
                align: TextAlign.center,
              ),
            ],
          ),
        ));
  }
}

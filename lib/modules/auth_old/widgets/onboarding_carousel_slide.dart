import 'package:carousel_slider/carousel_slider.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth_old/auth_vars.dart';
import 'package:trustmedis_careezy/modules/auth_old/controllers/auth_controller.dart';
import 'package:trustmedis_careezy/modules/auth_old/models/onboarding_carousel_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class OnboardingCarouselSlide extends StatefulWidget {
  const OnboardingCarouselSlide({super.key});

  @override
  State<OnboardingCarouselSlide> createState() =>
      _OnboardingCarouselSlideState();
}

class _OnboardingCarouselSlideState extends State<OnboardingCarouselSlide> {
  final controller = Get.find<AuthController>();

  List<Widget> dots() {
    return AuthVars.onboardingCarousel
        .mapIndexed((i, _) => Obx(
              () => MSpacing(
                symmetric: MSpacingType.horizontal,
                level: SpacingLevel.l0,
                child: Container(
                  width: 24,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == controller.onboardingCarouselIndex.value
                        ? Colors.white
                        : MColors.grey.l6,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(6),
                    ),
                  ),
                ),
              ),
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final height = Get.width * 1.04;

    CarouselController buttonCarouselController = CarouselController();

    return Stack(
      children: [
        CarouselSlider(
          carouselController: buttonCarouselController,
          options: CarouselOptions(
            height: height,
            viewportFraction: 1,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 8),
            onPageChanged: (index, _) {
              controller.onboardingCarouselIndex.value = index;
            },
          ),
          items: AuthVars.onboardingCarousel.map(
            (dt) {
              return Builder(
                builder: (BuildContext context) {
                  return contentCarousel(height, dt);
                },
              );
            },
          ).toList(),
        ),
        Positioned(
          bottom: 0,
          child: MSpacingSide(
            bottomLevel: SpacingLevel.l2,
            child: SizedBox(
              width: Get.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: dots(),
              ),
            ),
          ),
        )
      ],
    );
  }

  Stack contentCarousel(double height, OnboardingCarouselModel dt) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: dt.gradientColors,
            ),
          ),
        ),
        Positioned.fill(
          top: 0,
          right: 0,
          child: Image.asset(
            dt.overlayAsset,
            fit: BoxFit.cover,
          ),
        ),
        SvgPicture.asset(
          dt.imageAsset,
        ),
      ],
    );
  }
}

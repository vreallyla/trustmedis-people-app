import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth/auth_vars.dart';
import 'package:trustmedis_careezy/modules/auth/controllers/auth_controller.dart';
import 'package:trustmedis_careezy/modules/auth/models/onboarding_carousel_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class OnboardingCarouselSlide extends StatefulWidget {
  const OnboardingCarouselSlide({super.key});

  @override
  State<OnboardingCarouselSlide> createState() =>
      _OnboardingCarouselSlideState();
}

class _OnboardingCarouselSlideState extends State<OnboardingCarouselSlide> {
  final controller = Get.find<AuthController>();
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    
    // Auto-play functionality
    Future.delayed(const Duration(seconds: 8), () {
      _autoPlay();
    });
  }

  void _autoPlay() {
    if (mounted) {
      int nextPage = (controller.onboardingCarouselIndex.value + 1) % AuthVars.onboardingCarousel.length;
      pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      
      Future.delayed(const Duration(seconds: 8), () {
        _autoPlay();
      });
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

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
    final height = Get.height * 0.60;


    return Stack(
      children: [
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: pageController,
            onPageChanged: (index) {
              controller.onboardingCarouselIndex.value = index;
            },
            itemCount: AuthVars.onboardingCarousel.length,
            itemBuilder: (context, index) {
              return contentCarousel(height, AuthVars.onboardingCarousel[index]);
            },
          ),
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
            opacity: const AlwaysStoppedAnimation(.3),
          ),
        ),
      ],
    );
  }
}

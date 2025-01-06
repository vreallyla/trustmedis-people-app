import 'package:flutter/material.dart';

class OnboardingCarouselModel {
  final String title;
  final String detail;
  final String imageAsset;
  final String overlayAsset;
  final List<Color> gradientColors;

  OnboardingCarouselModel({
    required this.title,
    required this.detail,
    required this.imageAsset,
    required this.overlayAsset,
    required this.gradientColors,
  });
}

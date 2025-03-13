import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

final Color typographyDefaultColor = MColors.dark.l9;
final Color typographyMiddleColor = MColors.dark.l6;
final Color typographyLightMoreColor = MColors.dark.l2;
final Color typographyLightColor = MColors.dark.l3;

class TypographyValueModel {
  final double fontSize;
  final double lineHeight;
  final FontWeight fontWeight;

  TypographyValueModel({
    required this.fontSize,
    this.lineHeight = 0,
    this.fontWeight = FontWeight.normal,
  });
}

class TypographyDefaultList<T> {
  final Map<T, TypographyValueModel> data;

  TypographyDefaultList({required this.data});
}

import 'package:flutter/material.dart';

class ButtonRowCardModel {
  final void Function()? onPressed;
  final bool? withGap;
  final String title;
  final String subtitle;
  final String? imageLocal;
  final String? imageUrl;
  final String? svgLocal;
  final Color? imageBg;
  final Widget? imageCustom;

  ButtonRowCardModel({
    required this.title,
    required this.subtitle,
    this.imageLocal,
    this.imageUrl,
    this.svgLocal,
    this.imageBg,
    this.imageCustom,
    this.onPressed,
    this.withGap,
  });
}

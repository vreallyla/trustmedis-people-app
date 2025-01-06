import 'package:flutter/material.dart';

class HomeMenuButtonModel {
  final String title;
  final String iconPath;
  final List<Color> colorGradients;
  final void Function() onTap;

  HomeMenuButtonModel({
    required this.title,
    required this.iconPath,
    required this.colorGradients,
    required this.onTap,
  });
}

import 'package:flutter/material.dart';

class BadgeBasicModel {
  final String text;
  final String imgUrl;
  final Color? textColor;
  final Color? bgColor;

  BadgeBasicModel({
    required this.text,
    required this.imgUrl,
    this.textColor,
    this.bgColor,
  });
}

import 'package:flutter/widgets.dart';

class CardTransRowStatus {
  final Color bgColor;
  final Color? textColor;
  final String iconify;
  final String value;
  final String label;

  CardTransRowStatus({
    required this.bgColor,
    this.textColor,
    required this.iconify,
    required this.value,
    required this.label,
  });
}

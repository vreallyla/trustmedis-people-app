import 'package:flutter/widgets.dart';

class CardRowDetailWithMultipleColsModel {
  final String label;
  final String? value;
  final Widget? child;
  final Color? valueColor;

  CardRowDetailWithMultipleColsModel({
    required this.label,
    this.value,
    this.child,
    this.valueColor,
  });
}

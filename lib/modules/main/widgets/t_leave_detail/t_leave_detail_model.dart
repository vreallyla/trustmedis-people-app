import 'package:flutter/widgets.dart';

class TLeaveDetailModel {
  final String label;
  final String key;
  String? value;
  Color? color;

  TLeaveDetailModel({
    required this.label,
    required this.key,
    this.value,
    this.color,
  });
}

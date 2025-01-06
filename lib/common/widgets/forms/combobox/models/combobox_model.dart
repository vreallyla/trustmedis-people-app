import 'package:flutter/material.dart';

class ComboBoxModel {
  final String value;
  final String label;
  final Map<String, dynamic>? others;
  final Widget? prefixIcon;

  static List<ComboBoxModel> parseFromMap(
      {required List data,
      required String valueKey,
      required String labelKey,
      List<String>? othersKeys,
      String? prefixIconKey}) {
    List<ComboBoxModel> resp = [];

    for (final dt in data) {
      Map<String, dynamic> others = {};
      for (final key in othersKeys ?? []) {
        others[key] = dt[key];
      }
      resp.add(ComboBoxModel(
        value: dt[valueKey] is String ? dt[valueKey] : '',
        label: dt[labelKey] is String ? dt[labelKey] : '',
        others: others,
        prefixIcon: dt[prefixIconKey] is Widget ? dt[prefixIconKey] : null,
      ));
    }

    return resp;
  }

  ComboBoxModel({
    required this.value,
    required this.label,
    this.others,
    this.prefixIcon,
  });

  Map get toMap => {
        'value': value,
        'label': label,
        'others': others,
        'prefixIcon': prefixIcon,
      };
}

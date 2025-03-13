import 'dart:ui';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_row_model.dart';

class DataListWithDateAndCategoryFilterRowModel {
  final void Function()? onTap;
  final String title;
  final String? subtitle1;
  final String? subtitle1Iconify;
  final String? subtitle2;
  final String? subtitle2Iconify;
  final String iconifyLeft;
  final Color? iconifyLeftColor;
  final Color? iconifyLeftBgColor;
  final List<CardTransRowStatus>? statusOpts;
  final String? statusValue;

  DataListWithDateAndCategoryFilterRowModel({
    this.onTap,
    required this.title,
    this.subtitle1,
    this.subtitle1Iconify,
    this.subtitle2,
    this.subtitle2Iconify,
    required this.iconifyLeft,
    this.iconifyLeftColor,
    this.iconifyLeftBgColor,
    required this.statusOpts,
    this.statusValue,
  });
}

class DataListWithDateAndCategoryFilterModel {
  String? category;
  DateTime? monthYear;

  DataListWithDateAndCategoryFilterModel({
    this.category,
    this.monthYear,
  });

  DataListWithDateAndCategoryFilterModel.fromJson(Map<String, dynamic> json) {
    monthYear = json['monthYear'];
    category = json['category'];
  }
}

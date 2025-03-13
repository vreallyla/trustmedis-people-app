import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';

class NotificationController extends GetxController {
  static String vSearch = 'search';
  static String vDateGroup = 'date_group';

  final formHelpers = FormHelpers(formData: {
    vSearch: TextEditingController().obs,
    vDateGroup: <String>['daily'].obs,
  });

  @override
  void dispose() {
    formHelpers.dispose();
    super.dispose();
  }
}

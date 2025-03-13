// ignore_for_file: unnecessary_cast

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';

class PermissionAddController extends GetxController {
  static String kPermissionType = 'permission_type';
  static String kDate = 'date';
  static String kStartTime = 'start_time';
  static String kEndTime = 'end_time';
  static String kReason = 'reason';

  final formHelpers = FormHelpers(formData: {
    kPermissionType: <ComboBoxModel>[].obs,
    kDate: (DateTime.now() as DateTime?).obs as Rx<DateTime?>,
    kStartTime: (TimeOfDay.now() as TimeOfDay?).obs as Rx<TimeOfDay?>,
    kEndTime: (TimeOfDay.now().replacing(hour: TimeOfDay.now().hour + 1)
            as TimeOfDay?)
        .obs as Rx<TimeOfDay?>,
    kReason: TextEditingController().obs,
  });

  @override
  void onClose() {
    formHelpers.dispose();
    super.onClose();
  }
}

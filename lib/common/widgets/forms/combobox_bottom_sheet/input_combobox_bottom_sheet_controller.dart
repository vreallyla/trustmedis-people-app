import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';

import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';

class InputComboBoxBottomSheetController extends GetxController {
  static String kSearch = 'search';
  static String kTempVal = 'temp_value';
  static String kData = 'data_list';

  // loading keys
  static String kLoading = LoadingKeys.iCombobox;
  static String kLoadingSubmit = '${LoadingKeys.iCombobox}-submit';

  final loadingC = Get.find<LoadingController>();

  @override
  void onReady() {
    loadingC.setTrue(kLoading);

    super.onReady();
  }

// init form utils
  final formHelpers = FormHelpers(formData: {
    kSearch: TextEditingController().obs,
    kTempVal: <ComboBoxModel>[].obs,
    kData: <ComboBoxModel>[].obs,
  });
}

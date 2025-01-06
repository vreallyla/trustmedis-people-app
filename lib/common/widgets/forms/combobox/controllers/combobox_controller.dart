import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/utils/form_helpers.dart';
import 'package:simfonia_hcis/common/utils/log.dart';
import 'package:simfonia_hcis/common/widgets/forms/combobox/models/combobox_model.dart';

class ComboBoxController extends GetxController {
  static String kSearch = 'search';

  final data = <ComboBoxModel>[].obs;
  final valuesTemp = <ComboBoxModel>[].obs;
  final isLoading = true.obs;

  final formHelpers = FormHelpers(formData: {
    kSearch: TextEditingController().obs,
  });

  @override
  void onInit() {
    Logger().error('message in');

    super.onInit();
  }

  @override
  void onClose() {
    Logger().error('message close');
    formHelpers.dispose();
    super.onClose();
  }
}

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

void closeKeyboard() {
  if (Get.context != null) FocusScope.of(Get.context!).unfocus();
}

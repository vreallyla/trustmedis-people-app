import 'package:get/get.dart';

class ResponsiveHelpers {
  double parse({double w1 = 0, double w2 = 0, double w3 = 0, double? width}) {
    final setWidth = width ?? Get.width;

    if (setWidth >= 500) return w1;

    if (setWidth >= 410) return w2;

    return w3;
  }
}

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/responsive_helpers.dart';

enum PaddingLevel { xl, lg, md, sm, xs }

class PaddingController extends GetxController {
  final width = Get.width.obs;
  final responsive = ResponsiveHelpers();

  double getPadding(PaddingLevel level) {
    if (level == PaddingLevel.lg) {
      return responsive.parse(w1: 24, w2: 20, w3: 16, width: width.value);
    }
    if (level == PaddingLevel.md) {
      return responsive.parse(w1: 20, w2: 16, w3: 12, width: width.value);
    }
    if (level == PaddingLevel.sm) {
      return responsive.parse(w1: 16, w2: 12, w3: 8, width: width.value);
    }
    if (level == PaddingLevel.xs) {
      return responsive.parse(w1: 14, w2: 10, w3: 6, width: width.value);
    }

    return responsive.parse(w1: 28, w2: 24, w3: 20, width: width.value);
  }
}

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';

class ErrorHelpers {
  void toComingSoon() {
    Get.toNamed(RouteKeys().errorComingSoon);
  }

  void notFound() {
    Get.toNamed(RouteKeys().errorNotFound);
  }

  void serveNoReacted() {
    Get.toNamed(RouteKeys().errorServerNoReacted);
  }
}

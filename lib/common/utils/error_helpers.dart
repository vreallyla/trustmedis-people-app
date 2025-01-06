import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';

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

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';

class PermissionFilterController extends GetxController {
  static String kStatus = 'status';

  final formHelpers = FormHelpers(formData: {kStatus: <String>[].obs});

  @override
  void onClose() {
    formHelpers.dispose();
    super.onClose();
  }
}

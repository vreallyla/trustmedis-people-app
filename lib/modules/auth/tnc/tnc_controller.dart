import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/models/persistents/tnc.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TncController extends GetxController {
  final isLoading = true.obs;
  final isApproved = false.obs;
  final tncData = TnCModel().obs;

  final storageC = StorageController();

  late Worker _everLoading;

  @override
  void onInit() {
    super.onInit();

    _everLoading = ever(isLoading, (val) {
      if (val == true) {
        isApproved.value = false; // Reset approval when loading starts
      }
    });
  }

  @override
  void onClose() {
    _everLoading.dispose();
    super.onClose();
  }

  Future<void> onSubmit() async {
    if (!isApproved.value ||
        tncData.value.version == null ||
        tncData.value.approvedDate == null) {
      return;
    }

    try {
      storageC.setTncData(tncData.value.version!);
      Get.offNamed(RouteKeys().authLogin);
    } catch (e) {
      // Handle any errors that occur during submission
      Logger().error('Error submitting TnC: $e');
    }
  }

  Future<void> onSkip() async {
    if (isLoading.value) {
      return;
    }

    try {
      Get.offNamed(RouteKeys().authLogin);
    } catch (e) {
      // Handle any errors that occur during submission
      Logger().error('Error submitting TnC: $e');
    }
  }

  void webviewMessage(JavaScriptMessage message) {
    tncData.value = TnCModel(
      version: message.message,
      approvedDate: DateTime.now(),
    ); // Assuming the message contains the version
  }
}

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';
import 'package:trustmedis_careezy/modules/fcm_redirect/fcm_redirect_vars.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen_controller.dart';

class FcmRedirectController extends GetxController {
  final vars = FcmRedirectVars();

  final storageC = StorageController();
  final splashScreenC = Get.find<SplashScreenController>();
  final loadingC = Get.find<LoadingController>();
  final authC = Get.find<AuthCredentialController>();

  void redirectNow() async {
    final token = storageC.getToken();
    final branchCode = storageC.getBranch();

    await Future.delayed(const Duration(milliseconds: 250));
    loadingC.setTrue(LoadingKeys.global);

    if (token == null || branchCode == null) {
      return Get.offAllNamed(RouteKeys().auth);
    }

    if (authC.vars.value.branch == null || authC.vars.value.token == null) {
      await splashScreenC.getProfiles(token);
    }

    Get.back();
    loadingC.setFalse(LoadingKeys.global);
    await Future.delayed(const Duration(milliseconds: 100));

    try {
      final String path = vars.getRouteByKey(vars.keyTShiftRep1Detail);
      Logger().info(path, title: 'redirect to:');
      authC.vars.value.isOpenNotifFromBg = false;
      Get.offNamed(path);
    } catch (e) {
      Logger().error(e, title: 'fcm redirect error');
      Get.back();
      ToastHelpers().run(ToastMessageModel(
        message: e.toString(),
        typeMsg: ToastMessageType.warning,
        title: Message.warnGlobal(),
        canClose: true,
      ));
    }
  }
}

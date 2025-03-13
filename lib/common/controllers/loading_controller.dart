import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';

class LoadingController extends GetxController {
  RxMap<String, bool> vars = <String, bool>{}.obs;

  final dialogHelper = DialogHelpers();

  /// made this if you need cancel you worker
  late Worker intervalWorker;

  @override
  void onInit() {
    intervalWorker = ever(
      vars,
      (val) {
        // show dialog loading when global key is true
        final cond = val[LoadingKeys.global] ?? false;

        if (cond) {
          dialogHelper.showLoading();
        } else {
          dialogHelper.closeLoading();
        }
      },
    );

    super.onInit();
  }

  @override
  void dispose() {
    intervalWorker.dispose();
    super.dispose();
  }

  bool getVars(String key) {
    return vars.keys.contains(key) ? vars[key]! : false;
  }

  bool checkKeys(String key) => vars.keys.contains(key);

  void setTrue(String key) {
    Logger().info("$key loading set to true");
    vars[key] = true;
  }

  void deleteKey(String key) {
    Logger().info("$key loading deleted");
    vars.remove(key);
  }

  void setFalse(String key) {
    Logger().info("$key loading set to false");
    vars[key] = false;
  }

  void switchCond(String key) {
    bool cond = checkKeys(key) ? !vars[key]! : true;
    Logger().info("$key loading set to ${cond ? 'true' : 'false'}");

    vars.value = {...vars, key: cond};
  }

  void globalTrue() {
    setTrue(LoadingKeys.global);
  }

  void globalFalse() {
    setFalse(LoadingKeys.global);
  }

  void globalSwitchVal() {
    switchCond(LoadingKeys.global);
  }
}

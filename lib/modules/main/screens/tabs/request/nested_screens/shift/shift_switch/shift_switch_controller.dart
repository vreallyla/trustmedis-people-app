import 'package:get/get.dart';
import 'package:simfonia_hcis/common/utils/log.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/shift/shift_switch/shift_switch_vars.dart';

class ShiftSwitchController extends GetxController {
  final tabActive = ShiftSwitchVars.tPending.obs;

  void changeTab(String tab) {
    if (!ShiftSwitchVars.tabs.map((e) => e.value).contains(tab)) {
      Logger().error('tab is invalid!');
      return;
    }

    tabActive.value = tab;
  }
}

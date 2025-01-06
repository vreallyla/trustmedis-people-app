import 'package:get/get.dart';
import 'package:simfonia_hcis/common/utils/log.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/approval/nested_screens/permission_assign/permission_assign_vars.dart';

class PermissionAssignController extends GetxController {
  final tabActive = PermissionAssignVars.tPending.obs;

  void changeTab(String tab) {
    if (!PermissionAssignVars.tabs.map((e) => e.value).contains(tab)) {
      Logger().error('tab is invalid!');
      return;
    }

    tabActive.value = tab;
  }
}

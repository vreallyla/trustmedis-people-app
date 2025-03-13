import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/permission_assign/permission_assign_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/permission_assign/permission_assign_controller.dart';

class PermissionAssignTabHeader extends StatelessWidget {
  const PermissionAssignTabHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PermissionAssignController>();

    return Obx(
      () => Tab1Screen(
        data: PermissionAssignVars.tabs,
        activeVal: controller.tabActive.value,
        onTap: controller.changeTab,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/models/shift_switch_approval_tab_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/shift_switch_approval_controller.dart';

class ShiftSwitchApprovalTabHeader extends StatelessWidget {
  const ShiftSwitchApprovalTabHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShiftSwitchApprovalController>();

    return Obx(
      () => Tab1Screen(
        data: ShiftSwitchApprovalTabtModel.tabs,
        activeVal: controller.tabActive.value,
        onTap: controller.changeTab,
      ),
    );
  }
}

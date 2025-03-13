import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/models/leave_approval_tab_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/leave_approval_controller.dart';

class LeaveApprovalTabHeader extends StatelessWidget {
  const LeaveApprovalTabHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LeaveApprovalController>();

    return Obx(
      () => Tab1Screen(
        data: LeaveApprovalTabtModel.tabs,
        activeVal: controller.tabActive.value,
        onTap: controller.changeTab,
      ),
    );
  }
}

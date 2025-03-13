import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch/shift_switch_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch/shift_switch_controller.dart';

class ShiftSwitchTabHeader extends StatelessWidget {
  const ShiftSwitchTabHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShiftSwitchController>();

    return Obx(
      () => Tab1Screen(
        data: ShiftSwitchVars.tabs,
        activeVal: controller.tabActive.value,
        onTap: controller.changeTab,
      ),
    );
  }
}

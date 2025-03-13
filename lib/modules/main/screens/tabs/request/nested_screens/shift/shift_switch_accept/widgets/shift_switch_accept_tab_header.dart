import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/models/shift_switch_accept_tab_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/shift_switch_accept_controller.dart';

class ShiftSwitchAcceptTabHeader extends StatelessWidget {
  const ShiftSwitchAcceptTabHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShiftSwitchAcceptController>();

    return Obx(
      () => Tab1Screen(
        data: ShiftSwitchAcceptTabtModel.tabs,
        activeVal: controller.tabActive.value,
        onTap: controller.changeTab,
      ),
    );
  }
}

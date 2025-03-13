import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/request_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ShiftScreen extends StatelessWidget {
  const ShiftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mainC = Get.find<MainController>();

    return RequestNestedScafold(
      title: 'Shift',
      child: Column(children: [
        ButtonCard(
          imageUrl: Assets.approvalShift,
          title: 'Switch Shift',
          imageBg: MColors.orange.l0,
          imageType: ButtonCardType.assetSvg,
          hasHr: true,
          hasChevron: true,
          onPressed: () {
            mainC.addNextRoute(RequestVars.k2ShiftSwitch);
          },
        ),
        ButtonCard(
          imageUrl: Assets.approvalAcceptShift,
          title: 'Accept Shift',
          imageBg: MColors.blue.l0,
          imageType: ButtonCardType.assetSvg,
          hasHr: true,
          hasChevron: true,
          onPressed: () {
            mainC.addNextRoute(RequestVars.k2ShiftAccept);
          },
        ),
      ]),
    );
  }
}

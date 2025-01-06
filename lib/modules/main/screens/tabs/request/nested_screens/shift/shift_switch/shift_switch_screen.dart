import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_card.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/shift/shift_switch/shift_switch_vars.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/shift/shift_switch/shift_switch_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/shift/shift_switch/widgets/shift_switch_tab_header.dart';

import 'package:simfonia_hcis/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

class ShiftSwitchScreen extends StatelessWidget {
  const ShiftSwitchScreen({super.key});

  List<Widget> dataWidget() {
    return ShiftSwitchVars.data
        .map((e) => MSpacing(
              symmetric: MSpacingType.vertical,
              level: SpacingLevel.l2,
              child: ButtonCard(
                onPressed: () =>
                    Get.toNamed('${RouteKeys().tShiftSwitchAccept}/akjshd'),
                imageUrl: Assets.iconprofileBlue,
                imageBg: MColors.blue.l0,
                title: e.title,
                subtitle: e.subtitle,
                imageType: ButtonCardType.assetSvg,
                removePaddingBottom: true,
              ),
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(ShiftSwitchController());

    return RequestNestedScafold(
        title: 'Switch Shift',
        withoutPadding: true,
        header: const ShiftSwitchTabHeader(),
        child: MSpacing(
          symmetric: MSpacingType.horizontal,
          level: SpacingLevel.l2,
          child: Column(
            children: [...dataWidget()],
          ),
        ));
  }
}

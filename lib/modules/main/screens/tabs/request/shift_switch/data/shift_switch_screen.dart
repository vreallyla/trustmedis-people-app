import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/widgets/shift_switch_approval_data_list.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/widgets/shift_switch_request_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/shift_switch_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchScreen extends StatelessWidget {
  const ShiftSwitchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ShiftSwitchDataController());

    Widget content() {
      if (c.tabActive.value == ShiftSwitchTabEnum.requester.toString()) {
        return const ShiftSwitchRequestDataList();
      }

      if (c.tabActive.value == ShiftSwitchTabEnum.approver.toString()) {
        return const ShiftSwitchApproverDataList();
      }

      return const SizedBox();
    }

    return Obx(
      () => ScaffoldTransaction(
        withScroll: false,
        withoutPaddingVertical: true,
        title: ShiftSwitchVars.title,
        head: TabWithIconify(
          activeVal: c.tabActive.value,
          data: ShiftSwitchVars.tabs,
          onTap: (value) {
            c.tabActive.value = value;
          },
        ),
        onPlusPressed:
            c.tabActive.value == ShiftSwitchTabEnum.requester.toString()
                ? () => Get.toNamed(RouteKeys().shiftSwitchNew)
                : null,
        child: Column(
          children: [
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),
            Expanded(child: content()),
          ],
        ),
      ),
    );
  }
}

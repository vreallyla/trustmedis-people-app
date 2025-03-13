import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/widgets/overtime_approval_data_list.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/widgets/overtime_request_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeScreen extends StatelessWidget {
  const OvertimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(OvertimeDataController());

    Widget content() {
      if (c.actAs.value == OverTimeRoleEnum.requester.toString()) {
        return const OvertimeRequestDataList();
      }

      if (c.actAs.value == OverTimeRoleEnum.approver.toString()) {
        return const OvertimeApproverDataList();
      }

      return const SizedBox();
    }

    return Obx(
      () => ScaffoldTransaction(
        withScroll: false,
        withoutPaddingVertical: true,
        title: OvertimeVars.title,
        onPlusPressed: c.actAs.value == OverTimeRoleEnum.requester.toString() &&
                c.canReqOvertime.value
            ? () => Get.toNamed(RouteKeys().overtimeNew)
            : null,
        head: TabWithIconify(
          activeVal: c.actAs.value.toString(),
          data: OvertimeVars.tabs,
          onTap: (value) {
            c.actAs.value = value == OverTimeRoleEnum.requester.toString()
                ? OverTimeRoleEnum.requester.toString()
                : OverTimeRoleEnum.approver.toString();
          },
        ),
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

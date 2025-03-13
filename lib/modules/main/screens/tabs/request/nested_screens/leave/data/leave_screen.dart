import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/widgets/leave_approval_data_list.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/widgets/leave_request_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/leave_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveScreen extends StatelessWidget {
  const LeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(LeaveDataController());

    Widget content() {
      if (c.tabActive.value == LeaveTabEnum.requester.toString()) {
        return const LeaveRequestDataList();
      }

      if (c.tabActive.value == LeaveTabEnum.approver.toString()) {
        return const LeaveApproverDataList();
      }

      return const SizedBox();
    }

    return Obx(
      () => ScaffoldTransaction(
        withScroll: false,
        withoutPaddingVertical: true,
        title: LeaveVars.title,
        head: TabWithIconify(
          activeVal: c.tabActive.value,
          data: LeaveVars.tabs,
          onTap: (value) {
            c.tabActive.value = value;
          },
        ),
        onPlusPressed: c.tabActive.value == LeaveTabEnum.requester.toString()
            ? () => Get.toNamed(RouteKeys().leaveNew)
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

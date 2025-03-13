import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/data/widgets/forgot_attend_approval_data_list.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/data/widgets/forgot_attend_request_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/data/forgot_attend_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/forgot_attend_vars.dart';

class ForgotAttendScreen extends StatelessWidget {
  const ForgotAttendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotAttendDataController());

    Widget content() {
      if (c.tabActive.value == ForgotAttendTabEnum.requester.toString()) {
        return const ForgotAttendRequestDataList();
      }

      if (c.tabActive.value == ForgotAttendTabEnum.approver.toString()) {
        return const ForgotAttendApproverDataList();
      }

      return const SizedBox();
    }

    return Obx(
      () => ScaffoldTransaction(
        withScroll: false,
        withoutPaddingVertical: true,
        title: ForgotAttendVars.title,
        head: TabWithIconify(
          activeVal: c.tabActive.value,
          data: ForgotAttendVars.tabs,
          onTap: (value) {
            c.tabActive.value = value;
          },
        ),
        onPlusPressed:
            c.tabActive.value == ForgotAttendTabEnum.requester.toString()
                ? () => Get.toNamed(RouteKeys().forgotAttendNew)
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

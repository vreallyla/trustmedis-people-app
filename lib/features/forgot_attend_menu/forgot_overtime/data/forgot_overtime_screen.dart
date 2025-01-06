import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';
import 'package:simfonia_hcis/common/widgets/layouts/scafold_transaction.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/common/widgets/tabs/tab_with_iconify.dart';
import 'package:simfonia_hcis/features/forgot_attend_menu/forgot_overtime/data/widgets/forgot_overtime_approval_data_list.dart';

import 'package:simfonia_hcis/features/forgot_attend_menu/forgot_overtime/data/widgets/forgot_overtime_request_data_list.dart';
import 'package:simfonia_hcis/features/forgot_attend_menu/forgot_overtime/data/forgot_overtime_data_controller.dart';
import 'package:simfonia_hcis/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';

class ForgotOvertimeScreen extends StatelessWidget {
  const ForgotOvertimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotOvertimeDataController());

    Widget content() {
      if (c.tabActive.value == ForgotOvertimeTabEnum.requester.toString()) {
        return const ForgotOvertimeRequestDataList();
      }

      if (c.tabActive.value == ForgotOvertimeTabEnum.approver.toString()) {
        return const ForgotOvertimeApproverDataList();
      }

      return const SizedBox();
    }

    return Obx(
      () => ScaffoldTransaction(
        withScroll: false,
        withoutPaddingVertical: true,
        title: ForgotOvertimeVars.title,
        head: TabWithIconify(
          activeVal: c.tabActive.value,
          data: ForgotOvertimeVars.tabs,
          onTap: (value) {
            c.tabActive.value = value;
          },
        ),
        onPlusPressed:
            c.tabActive.value == ForgotOvertimeTabEnum.requester.toString()
                ? () => Get.toNamed(RouteKeys().forgotOvertimeNew)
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

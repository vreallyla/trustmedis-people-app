import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/data/widgets/dispensation_approval_data_list.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/data/widgets/dispensation_request_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/data/dispensation_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationScreen extends StatelessWidget {
  const DispensationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DispensationDataController());

    Widget content() {
      if (c.tabActive.value == DispensationTabEnum.requester.toString()) {
        return const DispensationRequestDataList();
      }

      if (c.tabActive.value == DispensationTabEnum.approver.toString()) {
        return const DispensationApproverDataList();
      }

      return const SizedBox();
    }

    return Obx(
      () => ScaffoldTransaction(
        withScroll: false,
        withoutPaddingVertical: true,
        title: DispensationVars.title,
        head: TabWithIconify(
          activeVal: c.tabActive.value,
          data: DispensationVars.tabs,
          onTap: (value) {
            c.tabActive.value = value;
          },
        ),
        onPlusPressed:
            c.tabActive.value == DispensationTabEnum.requester.toString()
                ? () => Get.toNamed(RouteKeys().dispensationNew)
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

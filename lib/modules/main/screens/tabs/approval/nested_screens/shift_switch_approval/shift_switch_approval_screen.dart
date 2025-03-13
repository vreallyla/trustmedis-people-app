import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/models/shift_switch_approval_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/shift_switch_approval_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/widgets/shift_switch_approval_row.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/widgets/shift_switch_approval_tab_header.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShiftSwitchApprovalScreen extends StatefulWidget {
  const ShiftSwitchApprovalScreen({
    super.key,
  });

  @override
  State<ShiftSwitchApprovalScreen> createState() =>
      _ShiftSwitchApprovalScreenState();
}

class _ShiftSwitchApprovalScreenState extends State<ShiftSwitchApprovalScreen> {
  final c = Get.put(ShiftSwitchApprovalController());
  final loadingC = Get.find<LoadingController>();

  @override
  void initState() {
    c.tabActive.value = RShiftQuery.statusPending;

    c.getList();

    super.initState();
  }

  List<ShiftSwitchApprovalRow> dataWidget() {
    return (loadingC.getVars(LoadingKeys.list)
            ? List.generate(
                8,
                (index) => ShiftSwitchApprovalListModel(
                  receiveId: 'reqId',
                  shiftId: 'reqId',
                  receiveDate: DateTime.now(),
                ),
              )
            : c.switchShiftReceiveList)
        .map((e) => ShiftSwitchApprovalRow(data: e))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return RequestNestedScafold(
      title: 'Switch Shift',
      withoutScroll: true,
      withoutPadding: true,
      header: const ShiftSwitchApprovalTabHeader(),
      child: Obx(
        () => Skeletonizer(
          enabled: loadingC.getVars(LoadingKeys.list),
          child: FetchDataList(
            onRefresh: c.refreshList,
            onLoad: c.nextList,
            data: dataWidget(),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/models/leave_approval_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/leave_approval_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/widgets/leave_approval_row.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/widgets/leave_approval_tab_header.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LeaveApprovalScreen extends StatefulWidget {
  const LeaveApprovalScreen({
    super.key,
  });

  @override
  State<LeaveApprovalScreen> createState() => _LeaveApprovalScreenState();
}

class _LeaveApprovalScreenState extends State<LeaveApprovalScreen> {
  final c = Get.put(LeaveApprovalController());
  final loadingC = Get.find<LoadingController>();

  @override
  void initState() {
    c.tabActive.value = RLeaveQuery.statusPending;

    c.getList();

    super.initState();
  }

  List<LeaveApprovalRow> dataWidget() {
    return (loadingC.getVars(LoadingKeys.list)
            ? List.generate(
                8,
                (index) => LeaveApprovalListModel(
                  receiveId: 'reqId',
                  typeName: 'dunno',
                  leaveId: 'reqId',
                  receiveDate: DateTime.now(),
                ),
              )
            : c.switchShiftReceiveList)
        .map((e) => LeaveApprovalRow(data: e))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return RequestNestedScafold(
      title: 'Leave',
      withoutScroll: true,
      withoutPadding: true,
      header: const LeaveApprovalTabHeader(),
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

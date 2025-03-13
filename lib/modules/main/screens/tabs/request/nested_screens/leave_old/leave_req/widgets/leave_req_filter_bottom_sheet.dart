import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_exc.dart';
import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/leave_req_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/models/leave_req_tab_model.dart';

class LeaveReqFilterBottomSheet extends StatelessWidget {
  const LeaveReqFilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<LeaveReqController>();
    final kStatus = LeaveReqController.kFilterStatus;

    return ButtomSheetCavas(
      title: 'Filter',
      height: 167,
      child: Column(
        children: [
          SizedBox(
            height: 86,
            child: InputButtonGroup(
              formHelpers: c.filterFormHelpers,
              label: 'Status',
              name: kStatus,
              data: LeaveReqTabModel.buttonInputOpts,
              minOneSelected: false,
              isSingle: true,
              values: c.filterFormHelpers.getButtonGroupValues(kStatus),
            ),
          ),

          // START: FOOTER BUTTON
          ButtonBackOrExc(
            bgColor: Colors.white,
            hasTopPadding: true,
            labelBack: 'Reset',
            labelExc: 'Apply',
            onBack: () {
              c.fStatus.value = RLeaveStatusType.all;
              c.filterFormHelpers.getButtonGroupValues(kStatus).value = [];
              Get.back();
              c.getList();
            },
            onExc: () {
              final statusRefs =
                  c.filterFormHelpers.getButtonGroupValues(kStatus);
              RLeaveStatusType status = RLeaveStatusType.all;

              if (statusRefs.isNotEmpty) {
                if (statusRefs[0] == RLeaveQuery.statusApproved) {
                  status = RLeaveStatusType.approved;
                } else if (statusRefs[0] == RLeaveQuery.statusRejected) {
                  status = RLeaveStatusType.rejected;
                } else if (statusRefs[0] == RLeaveQuery.statusPending) {
                  status = RLeaveStatusType.pending;
                }
              }

              c.fStatus.value = status;
              Get.back();
              c.getList();
            },
          ),
          // END: FOOTER BUTTON
        ],
      ),
    );
  }
}

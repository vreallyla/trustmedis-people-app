import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_exc.dart';
import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/models/shift_switch_req_tab_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/shift_switch_req_controller.dart';

class ShiftSwitchReqFilterBottomSheet extends StatelessWidget {
  const ShiftSwitchReqFilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ShiftSwitchReqController>();
    final kStatus = ShiftSwitchReqController.kFilterStatus;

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
              data: ShiftSwitchReqTabModel.buttonInputOpts,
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
              c.fStatus.value = RShiftStatusType.all;
              c.filterFormHelpers.getButtonGroupValues(kStatus).value = [];
              Get.back();
              c.getList();
            },
            onExc: () {
              final statusRefs =
                  c.filterFormHelpers.getButtonGroupValues(kStatus);
              RShiftStatusType status = RShiftStatusType.all;

              if (statusRefs.isNotEmpty) {
                if (statusRefs[0] == ShiftSwitchReqTabModel.tApproved) {
                  status = RShiftStatusType.approved;
                } else if (statusRefs[0] == ShiftSwitchReqTabModel.tRejected) {
                  status = RShiftStatusType.rejected;
                } else if (statusRefs[0] == ShiftSwitchReqTabModel.tPending) {
                  status = RShiftStatusType.pending;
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_large.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/leave_req_controller.dart';

class LeaveAddBottomSheet extends StatelessWidget {
  const LeaveAddBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LeaveReqController>();

    return ButtomSheetCavas(
      height: 460,
      title: 'Add Leave',
      child: Column(
        children: [
          // START: INPUT COMBOBOX
          InputComboBox(
            label: 'Permission Type',
            rules: const [InputComboBoxRules.required],
            name: LeaveReqController.kLeaveType,
            isSmall: true,
            placeholder: 'pilih',
            formHelpers: controller.formHelpers,
            values: controller.formHelpers
                .getComboBoxValues(LeaveReqController.kLeaveType),
            onFilter: (q, _) async => await controller.getLeaveTypes(q),
            onChanges: (d) =>
                controller.inputTypeChanges(d.isNotEmpty ? d[0] : null),
          ),
          // END: INPUT COMBOBOX

          Padding(
            padding:
                const EdgeInsets.only(left: 8, right: 8, top: 4, bottom: 16),
            child: Obx(
              () => BadgeLarge(
                text: controller.badgeIndi.value.text,
                imgUrl: controller.badgeIndi.value.imgUrl,
                bgColor: controller.badgeIndi.value.bgColor,
                textColor: controller.badgeIndi.value.textColor,
              ),
            ),
          ),
          // START: INPUT DATE
          InputDate(
            name: LeaveReqController.kStartDate,
            rules: const [InputDateRules.required],
            label: 'Start Date',
            isSmall: true,
            formHelpers: controller.formHelpers,
            value: controller.formHelpers
                .getDateValues(LeaveReqController.kStartDate),
            placeholder: 'Choose',
          ),
          // END: INPUT DATE

          // START: INPUT DATE
          InputDate(
            name: LeaveReqController.kEndDate,
            rules: const [InputDateRules.required],
            label: 'End Date',
            isSmall: true,
            formHelpers: controller.formHelpers,
            value: controller.formHelpers
                .getDateValues(LeaveReqController.kEndDate),
            placeholder: 'Choose',
          ),
          // END: INPUT DATE

          InputTextArea(
            controller: controller.formHelpers
                .getTextController(LeaveReqController.kReason),
            label: 'Reason',
            isSmall: true,
            formHelpers: controller.formHelpers,
            rules: const [InputTextAreaRules.required],
            name: LeaveReqController.kReason,
          ),

          const SizedBox(
            height: 24,
          ),
          Obx(
            () => ButtonPrimary(
              textButton: 'Submit',
              onPressed: controller.onSubmit,
              hiddenWhenKeyboardOpen: true,
              width: double.infinity,
              isDisabled: controller.formDisabled.value,
            ),
          ),
        ],
      ),
    );
  }
}

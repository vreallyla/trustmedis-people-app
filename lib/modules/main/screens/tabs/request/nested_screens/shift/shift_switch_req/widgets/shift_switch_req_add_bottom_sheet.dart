import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/shift_switch_req_controller.dart';

class ShiftSwitchReqAddBottomSheet extends StatefulWidget {
  const ShiftSwitchReqAddBottomSheet({super.key});

  @override
  State<ShiftSwitchReqAddBottomSheet> createState() =>
      _ShiftSwitchReqAddBottomSheetState();
}

class _ShiftSwitchReqAddBottomSheetState
    extends State<ShiftSwitchReqAddBottomSheet> {
  final kDate = ShiftSwitchReqController.kDate;
  final kcurrShift = ShiftSwitchReqController.kcurrShift;
  final knewShift = ShiftSwitchReqController.knewShift;
  final kReason = ShiftSwitchReqController.kReason;

  final controller = Get.find<ShiftSwitchReqController>();

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ShiftSwitchReqController>();

    return ButtomSheetCavas(
      title: 'Add Shift Switch',
      height: 408,
      child: Column(
        children: [
          // START: INPUT DATE
          InputDate(
            name: kDate,
            rules: const [InputDateRules.required],
            label: 'Date',
            isSmall: true,
            formHelpers: controller.formHelpers,
            value: controller.formHelpers.getDateValues(kDate),
          ),
          // END: INPUT DATE

          // START: INPUT COMBOBOX
          InputComboBox(
            label: 'Current Shift',
            isSmall: true,
            hideSearchInput: true,
            rules: const [InputComboBoxRules.required],
            name: kcurrShift,
            formHelpers: controller.formHelpers,
            values: controller.formHelpers.getComboBoxValues(kcurrShift),
            onFilter: (q, _) async => await c.getMShiftList(q: q),
            // data: ShiftModel.data,
          ),
          // END: INPUT COMBOBOX

          // START: INPUT COMBOBOX
          InputComboBox(
            label: 'New Shift',
            isSmall: true,
            hideSearchInput: true,
            rules: const [InputComboBoxRules.required],
            name: knewShift,
            formHelpers: controller.formHelpers,
            values: controller.formHelpers.getComboBoxValues(knewShift),
            onFilter: (q, _) async =>
                await c.getMShiftList(q: q, isNewShift: true),
            // data: ShiftModel.data,
          ),
          // END: INPUT COMBOBOX

          // START: REASON
          InputTextArea(
            isSmall: true,
            rules: const [
              InputTextAreaRules.required,
            ],
            name: kReason,
            formHelpers: controller.formHelpers,
            controller: controller.formHelpers.getTextController(
              kReason,
            ),
            label: 'Reason',
          ),
          // END: REASON

          const SizedBox(
            height: 32,
          ),

          // Obx(
          //   () =>
          ButtonPrimary(
            hiddenWhenKeyboardOpen: true,
            width: double.infinity,
            level: ButtonLevel.md,
            textLoading: 'Sending...',
            textButton: 'Submit',
            onPressed: c.openStaffFungsiOpts,
          ),
          // ),
        ],
      ),
    );
  }
}

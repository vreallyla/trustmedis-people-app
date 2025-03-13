import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/forms/time/input_time.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/controllers/permission_add_controller.dart';

class PermissionAddBottomSheet extends StatelessWidget {
  const PermissionAddBottomSheet({super.key});

  List<ComboBoxModel> comboBoxData() {
    return [
      ComboBoxModel(value: '1', label: 'foo'),
      ComboBoxModel(value: '2', label: 'bar'),
      ComboBoxModel(value: '3', label: 'circle'),
      ComboBoxModel(value: '4', label: 'square'),
      // ComboBoxModel(value: '5', label: 'triagle'),
      // ComboBoxModel(value: '6', label: 'box'),
      // ComboBoxModel(value: '7', label: 'octagon'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PermissionAddController());

    onSubmit() {
      // DialogHelpers().commingSoon();
      // return;
      if (controller.formHelpers.isValidateValid()) {
        DialogHelpers().commingSoon();
      }
    }

    return ButtomSheetCavas(
      height: 421,
      title: 'Add Permission',
      child: Column(
        children: [
          // START: INPUT COMBOBOX
          InputComboBox(
            label: 'Permission Type',
            rules: const [InputComboBoxRules.required],
            name: PermissionAddController.kPermissionType,
            isSmall: true,
            placeholder: 'pilih',
            formHelpers: controller.formHelpers,
            values: controller.formHelpers
                .getComboBoxValues(PermissionAddController.kPermissionType),
            data: comboBoxData(),
          ),
          // END: INPUT COMBOBOX

          // START: INPUT DATE
          InputDate(
            name: PermissionAddController.kDate,
            rules: const [InputDateRules.required],
            label: 'Date',
            isSmall: true,
            formHelpers: controller.formHelpers,
            value: controller.formHelpers
                .getDateValues(PermissionAddController.kDate),
            placeholder: 'Choose',
          ),
          // END: INPUT DATE

          // START: INPUT TIME
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // START: INPUT START TIME
              Expanded(
                child: InputTime(
                  name: PermissionAddController.kStartTime,
                  label: 'Start Time',
                  isSmall: true,
                  formHelpers: controller.formHelpers,
                  rules: const [InputTimeRules.required],
                  value: controller.formHelpers
                      .getTimeValues(PermissionAddController.kStartTime),
                  placeholder: 'Choose',
                ),
              ),
              // END: INPUT START TIME

              // START: GAP
              const MSpacingGap(
                level: SpacingLevel.l2,
                symmetric: MSpacingType.horizontal,
              ),
              // END: GAP

              // START: INPUT END TIME
              Expanded(
                child: InputTime(
                  name: PermissionAddController.kEndTime,
                  label: 'End Time',
                  isSmall: true,
                  rules: const [InputTimeRules.required],
                  formHelpers: controller.formHelpers,
                  value: controller.formHelpers
                      .getTimeValues(PermissionAddController.kEndTime),
                  placeholder: 'Choose',
                ),
              ),
              // END: INPUT END TIME
            ],
          ),
          // END: INPUT TIME

          // START: INPUT REASON
          InputTextArea(
            controller: controller.formHelpers
                .getTextController(PermissionAddController.kReason),
            label: 'Reason',
            isSmall: true,
            rules: const [InputTextAreaRules.required],
            name: PermissionAddController.kReason,
          ),
          // END: INPUT REASON

          // START: GAP
          const MSpacingGap(level: SpacingLevel.l3),
          // END: GAP

          // START: BUTTON SUBMIT
          ButtonPrimary(
            hiddenWhenKeyboardOpen: true,
            textButton: 'Submit',
            onPressed: onSubmit,
            width: double.infinity,
          ),
          // END: BUTTON SUBMIT
        ],
      ),
    );
  }
}

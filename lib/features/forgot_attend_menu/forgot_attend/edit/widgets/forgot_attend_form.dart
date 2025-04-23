import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/forms/time/input_time.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/edit/forgot_attend_edit_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ForgotAttendForm extends StatelessWidget {
  const ForgotAttendForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ForgotAttendEditController>();

    final kEmployeeCode = ForgotAttendVars.employeeCode;
    final kEmployeeName = ForgotAttendVars.employeeName;
    final kDivision = ForgotAttendVars.divisionName;
    final kSubDivision = ForgotAttendVars.subDivisionName;

    final kType = ForgotAttendVars.type;
    final kEntryDate = ForgotAttendVars.entryDate;
    final kExitDate = ForgotAttendVars.exitDate;
    final kCheckinTime = ForgotAttendVars.checkinTime;
    final kCheckoutTime = ForgotAttendVars.checkoutTime;
    final kDesc = ForgotAttendVars.description;

    return Column(
      children: [
        CardWithHead(
          titleBgGradients: headVariantBlue,
          title: 'Data Karyawan',
          child: Obx(
            () => Skeletonizer(
              enabled: c.isLoadDataPending.value || c.detailC.loading.value,
              child: Column(children: [
                // START: EMPLOYEE CODE
                InputText(
                  formHelpers: c.formHelpers,
                  name: kEmployeeCode,
                  isSmall: true,
                  controller: c.formHelpers.getTextController(kEmployeeCode),
                  label: 'ID Karyawan',
                  disabled: true,
                  textInputAction: TextInputAction.next,
                ),
                // END: EMPLOYEE CODE

                // START: EMPLOYEE NAME
                InputText(
                  formHelpers: c.formHelpers,
                  isSmall: true,
                  name: kEmployeeName,
                  controller: c.formHelpers.getTextController(kEmployeeName),
                  label: ForgotAttendLabel.employeeName,
                  disabled: true,
                  textInputAction: TextInputAction.next,
                ),
                // END: EMPLOYEE NAME

                // START: EMPLOYEE DIVISION
                InputText(
                  formHelpers: c.formHelpers,
                  isSmall: true,
                  name: kDivision,
                  controller: c.formHelpers.getTextController(kDivision),
                  label: ForgotAttendLabel.divisionName,
                  disabled: true,
                  textInputAction: TextInputAction.next,
                ),
                // END: EMPLOYEE DIVISION

                // STARTSUB: EMPLOYEE DIVISION
                InputText(
                  formHelpers: c.formHelpers,
                  isSmall: true,
                  name: kSubDivision,
                  controller: c.formHelpers.getTextController(kSubDivision),
                  label: ForgotAttendLabel.subDivisionName,
                  disabled: true,
                  textInputAction: TextInputAction.next,
                ),
                // END: EMPLOYEE SUBDIVISION
              ]),
            ),
          ),
        ),

        // GAP
        const MSpacingGap(
          level: SpacingLevel.l2,
        ),

        CardWithHead(
          titleBgGradients: headVariantGrey,
          title: 'Lembar Isian',
          child: Obx(
            () => Skeletonizer(
              enabled: c.isLoadDataPending.value || c.detailC.loading.value,
              child: Column(
                children: [
                  // START: OVERTIME TYPE INPUT COMBOBOX
                  InputComboBox(
                    label: ForgotAttendLabel.type,
                    isSmall: true,
                    rules: const [InputComboBoxRules.required],
                    name: kType,
                    placeholder: 'Pilih Jenis',
                    formHelpers: c.formHelpers,
                    hideSearchInput: true,
                    values: c.formHelpers.getComboBoxValues(kType),
                    data: [
                      ComboBoxModel(
                          value: 'Lupa jam masuk', label: 'Lupa jam masuk'),
                      ComboBoxModel(
                          value: 'Lupa jam keluar', label: 'Lupa jam keluar'),
                    ],
                  ),
                  // END: OVERTIME TYPE INPUT COMBOBOX

                  // START: INPUT DATE
                  InputDate(
                    name: kEntryDate,
                    withBottomSheet: true,
                    lastDate: dateAddTime(from: DateTime.now(), days: 364 * 20),
                    rules: const [InputDateRules.required],
                    label: ForgotAttendLabel.entryDate,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    value: c.formHelpers.getDateValues(kEntryDate),
                    placeholder: 'Pilih Tanggal',
                  ),
                  // END: INPUT DATE
                  // START: INPUT DATE
                  InputDate(
                    name: kExitDate,
                    withBottomSheet: true,
                    lastDate: dateAddTime(from: DateTime.now(), days: 364 * 20),
                    rules: const [InputDateRules.required],
                    label: ForgotAttendLabel.exitDate,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    value: c.formHelpers.getDateValues(kExitDate),
                    placeholder: 'Pilih Tanggal',
                  ),
                  // END: INPUT DATE

                  // START: INPUT TIME
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // START: INPUT START TIME
                      Expanded(
                        child: InputTime(
                          name: kCheckinTime,
                          disabled:
                              c.formHelpers.getComboBoxValues('type').isEmpty ||
                                  c.formHelpers
                                          .getComboBoxValues('type')[0]
                                          .value ==
                                      'Lupa jam keluar',
                          withBottomSheet: true,
                          label: ForgotAttendLabel.checkinTime,
                          isSmall: true,
                          formHelpers: c.formHelpers,
                          rules:
                              c.formHelpers.getComboBoxValues('type').isEmpty ||
                                      c.formHelpers
                                              .getComboBoxValues('type')[0]
                                              .value ==
                                          'Lupa jam masuk'
                                  ? [InputTimeRules.required]
                                  : [],
                          value: c.formHelpers.getTimeValues(kCheckinTime),
                          placeholder: 'Pilih Jam',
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
                          name: kCheckoutTime,
                          disabled:
                              c.formHelpers.getComboBoxValues('type').isEmpty ||
                                  c.formHelpers
                                          .getComboBoxValues('type')[0]
                                          .value ==
                                      'Lupa jam masuk',
                          withBottomSheet: true,
                          label: ForgotAttendLabel.checkoutTime,
                          isSmall: true,
                          rules:
                              c.formHelpers.getComboBoxValues('type').isEmpty ||
                                      c.formHelpers
                                              .getComboBoxValues('type')[0]
                                              .value ==
                                          'Lupa jam keluar'
                                  ? [InputTimeRules.required]
                                  : [],
                          formHelpers: c.formHelpers,
                          value: c.formHelpers.getTimeValues(kCheckoutTime),
                          placeholder: 'Pilih Jam',
                        ),
                      ),
                      // END: INPUT END TIME
                    ],
                  ),
                  // END: INPUT TIME

                  // START: DESC
                  InputTextArea(
                    controller: c.formHelpers.getTextController(kDesc),
                    label: ForgotAttendLabel.description,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    rules: const [InputTextAreaRules.required],
                    name: kDesc,
                    placeholder: 'Isi deskripsi Kehadiran',
                  ),
                  // END: DESC
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

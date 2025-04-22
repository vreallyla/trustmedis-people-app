import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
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
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/edit/overtime_edit_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OvertimeForm extends StatelessWidget {
  const OvertimeForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<OvertimeEditController>();

    final kEmployeeCode = OvertimeVars.employeeCode;
    final kEmployeeName = OvertimeVars.employeeName;
    final kDivision = OvertimeVars.divisionName;
    final kSubDivision = OvertimeVars.subDivisionName;
    final kDateStart = OvertimeVars.dateStart;
    final kDateEnd = OvertimeVars.dateEnd;
    final kOvertimeId = OvertimeVars.overtimeId;
    final kDesc = OvertimeVars.description;
    final kTarget = OvertimeVars.target;
    final kStartHours = OvertimeVars.startHour;
    final kEndHours = OvertimeVars.endHour;
    final kTotalHours = OvertimeVars.totalHours;
    final kLocation = OvertimeVars.location;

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
                  label: 'Nama Karyawan',
                  disabled: true,
                  textInputAction: TextInputAction.next,
                ),
                // END: EMPLOYEE NAME

                // START: DIVISION NAME
                InputText(
                  formHelpers: c.formHelpers,
                  isSmall: true,
                  name: kDivision,
                  controller: c.formHelpers.getTextController(kDivision),
                  label: OvertimeLabel.divisionName,
                  disabled: true,
                  textInputAction: TextInputAction.next,
                ),
                // END: DIVISION NAME

                // START: DIVISION NAME
                InputText(
                  formHelpers: c.formHelpers,
                  isSmall: true,
                  name: kSubDivision,
                  controller: c.formHelpers.getTextController(kSubDivision),
                  label: OvertimeLabel.subDivisionName,
                  disabled: true,
                  textInputAction: TextInputAction.next,
                ),
                // END: DIVISION NAME
              ]),
            ),
          ),
        ),

        // GAP
        const MSpacingGap(level: SpacingLevel.l2),

        CardWithHead(
          titleBgGradients: headVariantGrey,
          title: 'Lembar Isian',
          child: Obx(
            () => Skeletonizer(
              enabled: c.isLoadDataPending.value,
              child: Column(
                children: [
                  // START: OVERTIME TYPE INPUT COMBOBOX
                  InputComboBox(
                    label: 'Jenis',
                    isSmall: true,
                    rules: const [InputComboBoxRules.required],
                    name: kOvertimeId,
                    placeholder: 'Pilih Jenis',
                    formHelpers: c.formHelpers,
                    values: c.formHelpers.getComboBoxValues(kOvertimeId),
                    onFilter: (q, _) async {
                      return ComboBoxModel.parseFromMap(
                        valueKey: 'id',
                        labelKey: 'name',
                        data: await c.fetchOvertimeTypes(q),
                      );
                    },
                  ),
                  // END: OVERTIME TYPE INPUT COMBOBOX

                  // START: LOCATION INPUT COMBOBOX
                  InputComboBox(
                    label: OvertimeLabel.location,
                    isSmall: true,
                    rules: const [InputComboBoxRules.required],
                    name: kLocation,
                    placeholder: 'Pilih ${OvertimeLabel.location}',
                    formHelpers: c.formHelpers,
                    values: c.formHelpers.getComboBoxValues(kLocation),
                    hideSearchInput: true,
                    data: OvertimeVars.locationOpts,
                  ),
                  // END: LOCATION INPUT COMBOBOX

                  // START: INPUT DATE
                  InputDate(
                    name: kDateStart,
                    withBottomSheet: true,
                    firstDate: getDateNow(),
                    lastDate: dateAddTime(from: DateTime.now(), days: 364 * 20),
                    rules: const [InputDateRules.required],
                    label: "${OvertimeLabel.date} Awal",
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    value: c.formHelpers.getDateValues(kDateStart),
                    placeholder: 'Pilih Tanggal',
                  ),
                  // END: INPUT DATE

                  // START: INPUT DATE
                  InputDate(
                    name: kDateEnd,
                    withBottomSheet: true,
                    firstDate: getDateNow(),
                    lastDate: dateAddTime(from: DateTime.now(), days: 364 * 20),
                    rules: const [InputDateRules.required],
                    label: "${OvertimeLabel.date} Akhir",
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    value: c.formHelpers.getDateValues(kDateEnd),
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
                          name: kStartHours,
                          withBottomSheet: true,
                          label: OvertimeLabel.startHour,
                          isSmall: true,
                          formHelpers: c.formHelpers,
                          rules: const [InputTimeRules.required],
                          value: c.formHelpers.getTimeValues(kStartHours),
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
                          name: kEndHours,
                          withBottomSheet: true,
                          label: OvertimeLabel.endHour,
                          isSmall: true,
                          rules: const [InputTimeRules.required],
                          formHelpers: c.formHelpers,
                          value: c.formHelpers.getTimeValues(kEndHours),
                          placeholder: 'Pilih Jam',
                        ),
                      ),
                      // END: INPUT END TIME
                    ],
                  ),
                  // END: INPUT TIME

                  // START: TOTAL HOURS
                  InputText(
                    formHelpers: c.formHelpers,
                    isSmall: true,
                    name: kTotalHours,
                    controller: c.formHelpers.getTextController(kTotalHours),
                    label: OvertimeLabel.totalHours,
                    disabled: true,
                    textInputAction: TextInputAction.next,
                  ),
                  // END: TOTAL HOURS

                  // START: DESC
                  InputTextArea(
                    controller: c.formHelpers.getTextController(kDesc),
                    label: OvertimeLabel.description,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    rules: const [InputTextAreaRules.required],
                    name: kDesc,
                    placeholder: 'Isi deskripsi lembur',
                  ),
                  // END: DESC

                  // START: target
                  InputTextArea(
                    controller: c.formHelpers.getTextController(kTarget),
                    label: OvertimeLabel.target,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    rules: const [InputTextAreaRules.required],
                    name: kTarget,
                    placeholder: 'Isi target lembur',
                  ),
                  // END: target
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

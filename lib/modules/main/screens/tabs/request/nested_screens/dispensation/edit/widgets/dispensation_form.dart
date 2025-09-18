import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/forms/time/input_time.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/edit/dispensation_edit_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DispensationForm extends StatelessWidget {
  const DispensationForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DispensationEditController>();

    final kEmployeeCode = DispensationVars.employeeCode;
    final kEmployeeName = DispensationVars.employeeName;
    final kDivision = DispensationVars.divisionName;
    final kSubDivision = DispensationVars.subDivisionName;
    final kDispensationId = DispensationVars.dispensationId;
    final kDate = DispensationVars.date;
    final kStartDate = DispensationVars.startDate;
    final kEndDate = DispensationVars.endDate;

    final kEndHour = DispensationVars.endHour;
    final kStartHour = DispensationVars.startHour;
    final kDesc = DispensationVars.description;
    final kTotalHours = DispensationVars.countHour;

    return Column(
      children: [
        CardWithHead(
          title: DispensationVars.titleForm1,
          titleBgGradients: headVariantBlue,
          child: Obx(
            () => Skeletonizer(
              enabled: c.isLoadDataPending.value || c.detailC.loading.value,
              child: Column(
                children: [
                  // START: EMPLOYEE CODE
                  InputText(
                    formHelpers: c.formHelpers,
                    name: kEmployeeCode,
                    isSmall: true,
                    controller: c.formHelpers.getTextController(kEmployeeCode),
                    label: DispensationLabel.employeeCode,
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
                    label: DispensationLabel.employeeName,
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
                    label: DispensationLabel.divisionName,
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
                    label: DispensationLabel.subDivisionName,
                    disabled: true,
                    textInputAction: TextInputAction.next,
                  ),
                  // END: EMPLOYEE SUBDIVISION
                ],
              ),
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
              enabled: c.isLoadDataPending.value || c.detailC.loading.value,
              child: Column(
                children: [
                  // START: OVERTIME TYPE INPUT COMBOBOX
                  InputComboBox(
                    label: DispensationLabel.dispensationId,
                    isSmall: true,
                    rules: const [InputComboBoxRules.required],
                    name: kDispensationId,
                    placeholder: 'Pilih Jenis',
                    formHelpers: c.formHelpers,
                    hideSearchInput: true,
                    values: c.formHelpers.getComboBoxValues(kDispensationId),
                    onFilter: (q, __) async {
                      return ComboBoxModel.parseFromMap(
                          valueKey: 'id',
                          labelKey: 'name',
                          othersKeys: ['type', 'balance'],
                          data: await c.fetchDispensationTypes(q));
                    },
                  ),
                  // END: OVERTIME TYPE INPUT COMBOBOX

                  // LABEL
                  if (c.isDayType.value)
                    MSpacingSide(
                      bottomLevel: SpacingLevel.l2,
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: spacingList[SpacingLevel.l1_5]!,
                          vertical: spacingList[SpacingLevel.l1]!,
                        ),
                        decoration: BoxDecoration(
                          color: MColors.primary.l2,
                          borderRadius: BorderRadius.all(
                            Radius.circular(
                              spacingList[SpacingLevel.l2]!,
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconifyIcon(
                              icon: "tabler:calendar-event",
                              color: MColors.primary.l6,
                              size: 16,
                            ),
                            const MSpacingGap(
                              level: SpacingLevel.l0,
                              symmetric: MSpacingType.horizontal,
                            ),
                            MText(
                              text:
                                  "Saldo Dispensasi: ${c.balanceDuration.value} ${c.isDayType.value ? 'Hari' : 'Jam'}",
                              color: MColors.primary.l6,
                              isBold: true,
                              level: MTextLevel.xs,
                            ),
                          ],
                        ),
                      ),
                    ),

                  // START: START INPUT DATE
                  if (c.isDayType.value)
                    InputDate(
                      name: kStartDate,
                      withBottomSheet: true,
                      lastDate:
                          dateAddTime(from: DateTime.now(), days: 364 * 20),
                      rules: const [InputDateRules.required],
                      label: DispensationLabel.startDate,
                      isSmall: true,
                      formHelpers: c.formHelpers,
                      value: c.formHelpers.getDateValues(kStartDate),
                      placeholder: 'Pilih Tanggal',
                    ),
                  // END: START INPUT DATE

                  // START: END INPUT DATE
                  if (c.isDayType.value)
                    InputDate(
                      name: kEndDate,
                      withBottomSheet: true,
                      lastDate:
                          dateAddTime(from: DateTime.now(), days: 364 * 20),
                      rules: const [InputDateRules.required],
                      label: DispensationLabel.endDate,
                      isSmall: true,
                      formHelpers: c.formHelpers,
                      value: c.formHelpers.getDateValues(kEndDate),
                      placeholder: 'Pilih Tanggal',
                    ),
                  // END: END INPUT DATE

                  // START: INPUT DATE
                  if (!c.isDayType.value)
                    InputDate(
                      name: kDate,
                      withBottomSheet: true,
                      lastDate:
                          dateAddTime(from: DateTime.now(), days: 364 * 20),
                      rules: const [InputDateRules.required],
                      label: DispensationLabel.date,
                      isSmall: true,
                      formHelpers: c.formHelpers,
                      value: c.formHelpers.getDateValues(kDate),
                      placeholder: 'Pilih Tanggal',
                    ),
                  // END: INPUT DATE

                  // START: INPUT TIME
                  if (!c.isDayType.value)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // START: INPUT START TIME
                        Expanded(
                          child: InputTime(
                            name: kStartHour,
                            withBottomSheet: true,
                            label: DispensationLabel.startHour,
                            isSmall: true,
                            formHelpers: c.formHelpers,
                            rules: const [InputTimeRules.required],
                            value: c.formHelpers.getTimeValues(kStartHour),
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
                            name: kEndHour,
                            withBottomSheet: true,
                            label: DispensationLabel.endHour,
                            isSmall: true,
                            rules: const [InputTimeRules.required],
                            formHelpers: c.formHelpers,
                            value: c.formHelpers.getTimeValues(kEndHour),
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
                    label: DispensationLabel.countHour,
                    disabled: true,
                    textInputAction: TextInputAction.next,
                  ),
                  // END: TOTAL HOURS

                  // START: DESC
                  InputTextArea(
                    controller: c.formHelpers.getTextController(kDesc),
                    label: DispensationLabel.description,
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

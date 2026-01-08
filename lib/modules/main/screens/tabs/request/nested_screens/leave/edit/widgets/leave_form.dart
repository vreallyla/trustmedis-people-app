import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/edit/leave_edit_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LeaveForm extends StatelessWidget {
  const LeaveForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<LeaveEditController>();

    final kEmployeeCode = LeaveVars.employeeCode;
    final kEmployeeName = LeaveVars.employeeName;
    final kDivision = LeaveVars.divisionName;
    final kSubDivision = LeaveVars.subDivisionName;
    final kLeaveId = LeaveVars.leaveId;
    final kStartDate = LeaveVars.startDate;
    final kEndDate = LeaveVars.endDate;
    final kDesc = LeaveVars.description;
    final kTotaDate = LeaveVars.countDate;

    return Column(
      children: [
        CardWithHead(
          title: LeaveVars.titleForm1,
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
                    label: LeaveLabel.employeeCode,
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
                    label: LeaveLabel.employeeName,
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
                    label: LeaveLabel.divisionName,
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
                    label: LeaveLabel.subDivisionName,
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
          child: Obx(() {
            final now = DateTime.now();
            return Skeletonizer(
              enabled: c.isLoadDataPending.value || c.detailC.loading.value,
              child: Column(
                children: [
                  // START: OVERTIME TYPE INPUT COMBOBOX
                  InputComboBox(
                    label: LeaveLabel.leaveId,
                    isSmall: true,
                    rules: const [InputComboBoxRules.required],
                    name: kLeaveId,
                    placeholder: 'Pilih Jenis',
                    formHelpers: c.formHelpers,
                    hideSearchInput: true,
                    values: c.formHelpers.getComboBoxValues(kLeaveId),
                    onFilter: (q, __) async {
                      return ComboBoxModel.parseFromMap(
                          valueKey: 'id',
                          labelKey: 'name',
                          othersKeys: [
                            'isBackdate',
                            'backdateLimitation',
                          ],
                          data: await c.fetchLeaveTypes(q));
                    },
                  ),
                  // END: OVERTIME TYPE INPUT COMBOBOX

                  // LABEL
                  MSpacingSide(
                    bottomLevel: SpacingLevel.l2,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: spacingList[SpacingLevel.l1_5]!,
                        vertical: spacingList[SpacingLevel.l1]!,
                      ),
                      decoration: BoxDecoration(
                        color: MColors.secondary.l3,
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
                            color: MColors.secondary.l8,
                            size: 16,
                          ),
                          const MSpacingGap(
                            level: SpacingLevel.l0,
                            symmetric: MSpacingType.horizontal,
                          ),
                          MText(
                            text:
                                "Sisa Cuti: ${c.leaveBalance.value < 0 ? '∞' : c.leaveBalance.value} Hari",
                            color: MColors.secondary.l8,
                            isBold: true,
                            level: MTextLevel.xs,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // START: INPUT DATE
                  InputDate(
                    name: kStartDate,
                    withBottomSheet: true,
                    firstDate: dateAddTime(
                      from: DateTime(now.year, now.month, now.day),
                      days: c.limitBackDate.value > 0
                          ? -c.limitBackDate.value + 1
                          : 0,
                    ),
                    lastDate: dateAddTime(
                        from: DateTime(now.year, now.month, now.day),
                        days: 364 * 20),
                    rules: const [InputDateRules.required],
                    label: LeaveLabel.startDate,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    value: c.formHelpers.getDateValues(kStartDate),
                    placeholder: 'Pilih Tanggal',
                  ),
                  // END: INPUT DATE

                  // START: INPUT DATE
                  InputDate(
                    name: kEndDate,
                    withBottomSheet: true,
                    lastDate: dateAddTime(from: DateTime.now(), days: 364 * 20),
                    rules: const [InputDateRules.required],
                    label: LeaveLabel.endDate,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    value: c.formHelpers.getDateValues(kEndDate),
                    placeholder: 'Pilih Tanggal',
                  ),
                  // END: INPUT DATE

                  // START: TOTAL DATE
                  InputText(
                    formHelpers: c.formHelpers,
                    isSmall: true,
                    name: kTotaDate,
                    controller: c.formHelpers.getTextController(kTotaDate),
                    label: LeaveLabel.countDate,
                    disabled: true,
                    textInputAction: TextInputAction.next,
                  ),
                  // END: TOTAL DATE

                  // START: DESC
                  InputTextArea(
                    controller: c.formHelpers.getTextController(kDesc),
                    label: LeaveLabel.description,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    rules: const [InputTextAreaRules.required],
                    name: kDesc,
                    placeholder: 'Isi deskripsi Cuti',
                  ),
                  // END: DESC

                  // START: FILE
                  InputFiles(
                    label: LeaveLabel.fileId,
                    rules: const [InputFileType.image],
                    name: LeaveVars.fileId,
                    values: c.formHelpers.getFileValues(LeaveVars.fileId),
                    formHelpers: c.formHelpers,
                  ),
                  // END: FILE
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}

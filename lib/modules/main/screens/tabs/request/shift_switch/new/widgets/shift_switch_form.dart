import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';

import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';

import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';

import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/new/shift_switch_new_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShiftSwitchForm extends StatelessWidget {
  const ShiftSwitchForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ShiftSwitchNewController>();

    final kEmployeeCode = ShiftSwitchVars.employeeCode;
    final kEmployeeName = ShiftSwitchVars.employeeName;
    final kDivision = ShiftSwitchVars.divisionName;
    final kSubDivision = ShiftSwitchVars.subDivisionName;

    final kAlasanTukar = ShiftSwitchVars.alasanTukar;
    final kPegawaiIdKepada = ShiftSwitchVars.pegawaiIdKepada;
    final kShiftIdAkhir = ShiftSwitchVars.shiftIdAkhir;
    final kShiftIdAwal = ShiftSwitchVars.shiftIdAwal;
    final kTanggalTukar = ShiftSwitchVars.tanggalTukar;

    return Column(
      children: [
        CardWithHead(
          title: ShiftSwitchVars.titleForm1,
          titleBgGradients: headVariantBlue,
          child: Obx(
            () => Skeletonizer(
              enabled: c.isLoadDataPending.value,
              child: Column(
                children: [
                  // START: EMPLOYEE CODE
                  InputText(
                    formHelpers: c.formHelpers,
                    name: kEmployeeCode,
                    isSmall: true,
                    controller: c.formHelpers.getTextController(kEmployeeCode),
                    label: ShiftSwitchLabel.employeeCode,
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
                    label: ShiftSwitchLabel.employeeName,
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
                    label: ShiftSwitchLabel.divisionName,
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
                    label: ShiftSwitchLabel.subDivisionName,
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
            final firstDate = DateTime(
              now.year,
              now.month,
              now.day + 1,
              0,
              0,
              0,
            );
            final endOfCurrentMonth = DateTime(
              now.year,
              now.month + 1,
              0,
              23,
              59,
              59,
            );
            final maxSelectableDate = endOfCurrentMonth.isBefore(firstDate)
                ? DateTime(
                    firstDate.year,
                    firstDate.month + 1,
                    0,
                    23,
                    59,
                    59,
                  )
                : endOfCurrentMonth;

            return Skeletonizer(
              enabled: c.isLoadDataPending.value,
              child: Column(
                children: [
                  // START: DATE INPUT
                  InputDate(
                    name: kTanggalTukar,
                    withBottomSheet: true,
                    firstDate: firstDate,
                    lastDate: maxSelectableDate,
                    rules: const [InputDateRules.required],
                    label: ShiftSwitchLabel.tanggalTukar,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    value: c.formHelpers.getDateValues(kTanggalTukar),
                    placeholder: 'Pilih Tanggal',
                  ),
                  // END: DATE INPUT

                  // START: REQUESTER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: MColors.grey.l0,
                      borderRadius: BorderRadius.all(
                        Radius.circular(8),
                      ),
                      border: Border.all(
                        color: MColors.grey.l3,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        // START: EMPLOYEE NAME
                        InputText(
                          formHelpers: c.formHelpers,
                          isSmall: true,
                          name: kEmployeeName,
                          controller:
                              c.formHelpers.getTextController(kEmployeeName),
                          label: ShiftSwitchLabel.pegawaiId,
                          disabled: true,
                          textInputAction: TextInputAction.next,
                        ),
                        // END: EMPLOYEE NAME

                        // START: SHIFT INPUT COMBOBOX
                        InputComboBox(
                          label: ShiftSwitchLabel.shiftIdAwal,
                          isSmall: true,
                          enabled: false,
                          rules: const [InputComboBoxRules.required],
                          name: kShiftIdAwal,
                          placeholder: 'Shift Pegawai',
                          formHelpers: c.formHelpers,
                          hideSearchInput: true,
                          values: c.formHelpers.getComboBoxValues(kShiftIdAwal),
                          onFilter: (q, __) async {
                            return ComboBoxModel.parseFromMap(
                                valueKey: 'id',
                                labelKey: 'name',
                                othersKeys: ['type', 'balance'],
                                data: await c.fetchShiftSwitchTypes(q));
                          },
                          withoutEnterSpace: true,
                        ),
                        // END: SHIFT INPUT COMBOBOX
                      ],
                    ),
                  ),
                  // END: REQUESTER

                  // START: DELIMITER
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        Expanded(
                            child: Container(
                          height: 1,
                          width: double.infinity,
                          color: MColors.grey.l3,
                        )),
                        const MSpacingGap(
                          level: SpacingLevel.l1_5,
                          symmetric: MSpacingType.horizontal,
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: MColors.blueIHC.l6,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: IconifyIcon(
                            icon: 'tabler:switch-vertical',
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                        const MSpacingGap(
                          level: SpacingLevel.l1_5,
                          symmetric: MSpacingType.horizontal,
                        ),
                        Expanded(
                            child: Container(
                          height: 1,
                          width: double.infinity,
                          color: MColors.grey.l3,
                        )),
                      ],
                    ),
                  ),
                  // END: DELIMITER

                  // START: REQUESTER
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: MColors.grey.l0,
                      borderRadius: BorderRadius.all(
                        Radius.circular(8),
                      ),
                      border: Border.all(
                        color: MColors.grey.l3,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        // START: INPUT PARTICIPANT
                        InputLabel(
                          label: ShiftSwitchLabel.pegawaiIdKepada,
                          isRequired: true,
                        ),
                        InputCanvas(
                          isSmall: true,
                          child: OutlinedButton(
                            onPressed: c.formHelpers
                                        .getDateValues(kTanggalTukar)
                                        .value ==
                                    null
                                ? null
                                : c.onOpenPartisipantBottomSheet,
                            style: OutlinedButton.styleFrom(
                              backgroundColor: c.formHelpers
                                          .getDateValues(kTanggalTukar)
                                          .value ==
                                      null
                                  ? MColors.grey.l2
                                  : Colors.white,
                              padding: EdgeInsets.only(
                                left: 16,
                                right: 16,
                              ),
                              side: BorderSide(
                                width: 1.5,
                                color: c.formHelpers
                                        .getValidateMessage(kPegawaiIdKepada)
                                        .isNotEmpty
                                    ? MColors.red.l6
                                    : MColors.grey.l4,
                              ),
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(4),
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: MText(
                                    text: c.formHelpers
                                            .getComboBoxValues(kPegawaiIdKepada)
                                            .isNotEmpty
                                        ? (c.formHelpers
                                            .getComboBoxValues(
                                                kPegawaiIdKepada)[0]
                                            .label)
                                        : (c.formHelpers
                                                    .getDateValues(
                                                        kTanggalTukar)
                                                    .value ==
                                                null
                                            ? 'Pilih ${ShiftSwitchLabel.tanggalTukar} Dulu'
                                            : 'Cari dan Pilih Pegawai'),
                                    level: MTextLevel.sm,
                                    color: c.formHelpers.getValues()[
                                                kPegawaiIdKepada] ==
                                            null
                                        ? MColors.grey.l5
                                        : MColors.grey.l8,
                                    align: TextAlign.start,
                                  ),
                                ),
                                const MSpacingGap(
                                  level: SpacingLevel.l0_5,
                                  symmetric: MSpacingType.horizontal,
                                ),
                                IconifyIcon(
                                    icon: 'tabler:search',
                                    size: 20,
                                    color: MColors.grey.l5),
                              ],
                            ),
                          ),
                        ),
                        if (c.formHelpers
                            .getValidateMessage(kPegawaiIdKepada)
                            .isNotEmpty)
                          MText(
                            text: c.formHelpers
                                .getValidateMessage(kPegawaiIdKepada)[0],
                            level: MTextLevel.xxs,
                            color: MColors.red.l6,
                          ),
                        MSpacingGap(
                          level: SpacingLevel.l2,
                        ),
                        // END: INPUT PARTICIPANT

                        // START: SHIFT INPUT COMBOBOX
                        InputComboBox(
                          label: ShiftSwitchLabel.shiftIdAkhir,
                          isSmall: true,
                          enabled: false,
                          rules: const [InputComboBoxRules.required],
                          name: kShiftIdAkhir,
                          placeholder: 'Shift Pegawai',
                          formHelpers: c.formHelpers,
                          hideSearchInput: true,
                          values:
                              c.formHelpers.getComboBoxValues(kShiftIdAkhir),
                          onFilter: (q, __) async {
                            return ComboBoxModel.parseFromMap(
                                valueKey: 'id',
                                labelKey: 'name',
                                othersKeys: ['type', 'balance'],
                                data: await c.fetchShiftSwitchTypes(q));
                          },
                          withoutEnterSpace: true,
                        ),
                        // END: SHIFT INPUT COMBOBOX
                      ],
                    ),
                  ),
                  // END: REQUESTER

                  // START: DESC
                  InputTextArea(
                    controller: c.formHelpers.getTextController(kAlasanTukar),
                    label: ShiftSwitchLabel.alasanTukar,
                    isSmall: true,
                    formHelpers: c.formHelpers,
                    rules: const [InputTextAreaRules.required],
                    name: kAlasanTukar,
                    placeholder: 'Isi deskripsi Keterangan',
                  ),
                  // END: DESC
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}

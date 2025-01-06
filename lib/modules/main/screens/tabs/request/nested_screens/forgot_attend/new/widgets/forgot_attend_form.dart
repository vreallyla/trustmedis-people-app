import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/utils/datetime_helpers.dart';
import 'package:simfonia_hcis/common/widgets/cards/card_with_head.dart';
import 'package:simfonia_hcis/common/widgets/forms/combobox/input_combobox.dart';
import 'package:simfonia_hcis/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:simfonia_hcis/common/widgets/forms/date/input_date.dart';
import 'package:simfonia_hcis/common/widgets/forms/input_text.dart';
import 'package:simfonia_hcis/common/widgets/forms/input_textarea.dart';
import 'package:simfonia_hcis/common/widgets/forms/time/input_time.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/forgot_attend/new/forgot_attend_new_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/forgot_attend/forgot_attend_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ForgotAttendForm extends StatelessWidget {
  const ForgotAttendForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ForgotAttendNewController>();

    final kEmployeeCode = ForgotAttendVars.employeeCode;
    final kEmployeeName = ForgotAttendVars.employeeName;
    final kType = ForgotAttendVars.type;
    final kEntryDate = ForgotAttendVars.entryDate;
    final kExitDate = ForgotAttendVars.exitDate;
    final kCheckinTime = ForgotAttendVars.checkinTime;
    final kCheckoutTime = ForgotAttendVars.checkoutTime;
    final kDesc = ForgotAttendVars.description;

    return CardWithHead(
      titleBgGradients: headVariantGrey,
      title: 'Lembar Isian',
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
                      withBottomSheet: true,
                      label: ForgotAttendLabel.checkinTime,
                      isSmall: true,
                      formHelpers: c.formHelpers,
                      rules: const [InputTimeRules.required],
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
                      withBottomSheet: true,
                      label: ForgotAttendLabel.checkoutTime,
                      isSmall: true,
                      rules: const [InputTimeRules.required],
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
    );
  }
}

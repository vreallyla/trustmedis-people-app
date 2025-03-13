import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_checkbox_bool.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_title.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';

class StrSipForm extends StatelessWidget {
  const StrSipForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileEditController>();

    final kExpiredDate = ProfileDetailVars.kExpiredDate;
    final kIssuedDate = ProfileDetailVars.kIssuedDate;
    final kPermitDocumentID = ProfileDetailVars.kPermitDocumentID;
    final kPermitNumber = ProfileDetailVars.kPermitNumber;

    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TITTLE
            InputCheckboxBool(
              isChecked: c.isStrActive.value,
              disabled: c.isStrFilled.value,
              onChanges: (val) {
                c.isStrActive.value = val;
              },
              child: const MTitle(value: 'Surat Tanda Registrasi'),
            ),

            // START: NUMBER
            InputText(
              formHelpers: c.strForm,
              disabled: !c.isStrActive.value,
              name: kPermitNumber,
              isSmall: true,
              controller: c.strForm.getTextController(kPermitNumber),
              label: 'Nomor',
              placeholder: 'Masukkan Nomor STR',
              rules: c.isStrActive.value ? [InputTextRules.required] : [],
            ),
            // END: NUMBER

            // START: ISSUE DATE
            InputDate(
              disabled: !c.isStrActive.value,
              name: kIssuedDate,
              withBottomSheet: true,
              rules: c.isStrActive.value ? [InputDateRules.required] : [],
              label: 'Tanggal Terbit',
              isSmall: true,
              formHelpers: c.strForm,
              value: c.strForm.getDateValues(kIssuedDate),
              placeholder: 'Pilih Tanggal',
            ),
            // END: ISSUE DATE

            // START: EXPIRED DATE
            InputDate(
              disabled: !c.isStrActive.value,
              name: kExpiredDate,
              withBottomSheet: true,
              rules: c.isStrActive.value ? [InputDateRules.required] : [],
              label: 'Berlaku Hingga',
              isSmall: true,
              formHelpers: c.strForm,
              value: c.strForm.getDateValues(kExpiredDate),
              placeholder: 'Pilih Tanggal',
            ),
            // END: EXPIRED DATE

            // START: FILE
            InputFiles(
              label: 'File Pendukung',
              disabled: !c.isStrActive.value,
              maxFileSizeMB: 5,
              rules: c.isStrActive.value
                  ? [
                      InputFileType.required,
                      InputFileType.pdf,
                    ]
                  : [
                      InputFileType.pdf,
                    ],
              name: kPermitDocumentID,
              values: c.strForm.getFileValues(kPermitDocumentID),
              formHelpers: c.strForm,
            ),
            // END: FILE

            // TITTLE
            InputCheckboxBool(
              isChecked: c.isSipActive.value,
              disabled: c.isSipFilled.value,
              onChanges: (val) {
                c.isSipActive.value = val;
              },
              child: const MTitle(value: 'Surat Izin Praktik'),
            ),

            // START: NUMBER
            InputText(
              formHelpers: c.sipForm,
              disabled: !c.isSipActive.value,
              name: kPermitNumber,
              isSmall: true,
              controller: c.sipForm.getTextController(kPermitNumber),
              label: 'Nomor',
              placeholder: 'Masukkan Nomor SIP',
              rules: c.isSipActive.value ? [InputTextRules.required] : [],
            ),
            // END: NUMBER

            // START: ISSUE DATE
            InputDate(
              disabled: !c.isSipActive.value,
              name: kIssuedDate,
              withBottomSheet: true,
              rules: c.isSipActive.value ? [InputDateRules.required] : [],
              label: 'Tanggal Terbit',
              isSmall: true,
              formHelpers: c.sipForm,
              value: c.sipForm.getDateValues(kIssuedDate),
              placeholder: 'Pilih Tanggal',
            ),
            // END: ISSUE DATE

            // START: EXPIRED DATE
            InputDate(
              disabled: !c.isSipActive.value,
              name: kExpiredDate,
              withBottomSheet: true,
              rules: c.isSipActive.value ? [InputDateRules.required] : [],
              label: 'Berlaku Hingga',
              isSmall: true,
              formHelpers: c.sipForm,
              value: c.sipForm.getDateValues(kExpiredDate),
              placeholder: 'Pilih Tanggal',
            ),
            // END: EXPIRED DATE

            // START: FILE
            InputFiles(
              label: 'File Pendukung',
              disabled: !c.isSipActive.value,
              maxFileSizeMB: 5,
              rules: c.isSipActive.value
                  ? [InputFileType.pdf, InputFileType.required]
                  : [InputFileType.pdf],
              name: kPermitDocumentID,
              values: c.sipForm.getFileValues(kPermitDocumentID),
              formHelpers: c.sipForm,
            ),
            // END: FILE
          ],
        ));
  }
}

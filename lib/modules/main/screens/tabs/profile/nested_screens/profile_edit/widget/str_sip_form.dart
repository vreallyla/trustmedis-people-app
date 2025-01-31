import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/forms/date/input_date.dart';
import 'package:simfonia_hcis/common/widgets/forms/files/input_files.dart';
import 'package:simfonia_hcis/common/widgets/forms/input_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_title.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';

class StrSipForm extends StatelessWidget {
  const StrSipForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileEditController>();

    final kExpiredDate = ProfileDetailVars.kExpiredDate;
    final kIssuedDate = ProfileDetailVars.kIssuedDate;
    final kPermitDocumentID = ProfileDetailVars.kPermitDocumentID;
    final kPermitNumber = ProfileDetailVars.kPermitNumber;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // TITTLE
        const MTitle(value: 'STR'),

        // START: NUMBER
        InputText(
          formHelpers: c.strForm,
          name: kPermitNumber,
          isSmall: true,
          controller: c.strForm.getTextController(kPermitNumber),
          label: 'Nomor',
          placeholder: 'Masukkan Nomor STR',
          rules: const [InputTextRules.required],
        ),
        // END: NUMBER

        // START: ISSUE DATE
        InputDate(
          name: kIssuedDate,
          withBottomSheet: true,
          rules: const [InputDateRules.required],
          label: 'Tanggal Terbit',
          isSmall: true,
          formHelpers: c.strForm,
          value: c.strForm.getDateValues(kIssuedDate),
          placeholder: 'Pilih Tanggal',
        ),
        // END: ISSUE DATE

        // START: EXPIRED DATE
        InputDate(
          name: kExpiredDate,
          withBottomSheet: true,
          rules: const [InputDateRules.required],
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
          rules: const [InputFileType.pdf,InputFileType.required],
          name: kPermitDocumentID,
          values: c.strForm.getFileValues(kPermitDocumentID),
          formHelpers: c.strForm,
        ),
        // END: FILE

        // TITTLE
        const MTitle(value: 'SIP'),

        // START: NUMBER
        InputText(
          formHelpers: c.educationForm,
          name: kPermitNumber,
          isSmall: true,
          controller: c.sipForm.getTextController(kPermitNumber),
          label: 'Nomor',
          placeholder: 'Masukkan Nomor SIP',
          rules: const [InputTextRules.required],
        ),
        // END: NUMBER

        // START: ISSUE DATE
        InputDate(
          name: kIssuedDate,
          withBottomSheet: true,
          rules: const [InputDateRules.required],
          label: 'Tanggal Terbit',
          isSmall: true,
          formHelpers: c.sipForm,
          value: c.sipForm.getDateValues(kIssuedDate),
          placeholder: 'Pilih Tanggal',
        ),
        // END: ISSUE DATE

        // START: EXPIRED DATE
        InputDate(
          name: kExpiredDate,
          withBottomSheet: true,
          rules: const [InputDateRules.required],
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
          rules: const [InputFileType.pdf,InputFileType.required],
          name: kPermitDocumentID,
          values: c.sipForm.getFileValues(kPermitDocumentID),
          formHelpers: c.sipForm,
        ),
        // END: FILE
      ],
    );
  }
}

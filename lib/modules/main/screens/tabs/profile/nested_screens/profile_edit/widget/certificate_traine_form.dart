import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/text_2_row.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/text_2_row_pdf.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';

class CertificateTraineForm extends StatelessWidget {
  const CertificateTraineForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileEditController>();

    final queryParams = Get.parameters; // Mendapatkan query params sebagai Map

    final kTypeCertificateTraine = ProfileDetailVars.kTypeCertificateTraine;
    final kLicenseNumber = ProfileDetailVars.kLicenseNumber;
    final kLicenseName = ProfileDetailVars.kLicenseName;
    final kEffectiveDate = ProfileDetailVars.kEffectiveDate;
    final kExpiryDate = ProfileDetailVars.kExpiryDate;
    final kFileId = ProfileDetailVars.kFileId;

    List<Widget> formWidget() {
      return [
        // START: TYPE
        InputComboBox(
          label: 'Jenis',
          hideSearchInput: true,
          placeholder: 'Pilih',
          rules: const [InputComboBoxRules.required],
          name: kTypeCertificateTraine,
          formHelpers: c.certificateTraineForm,
          values:
              c.certificateTraineForm.getComboBoxValues(kTypeCertificateTraine),
          isSmall: true,
          data: ProfileDetailVars()
              .certificateTraineOpts
              .map<ComboBoxModel>(((e) => ComboBoxModel(
                    value: e,
                    label: e,
                  )))
              .toList(),
        ),
        // END: TYPE

        // START: NAME
        InputText(
          formHelpers: c.certificateTraineForm,
          name: kLicenseName,
          isSmall: true,
          controller: c.certificateTraineForm.getTextController(kLicenseName),
          label: 'Nama',
          placeholder: 'Masukkan Nama',
          rules: const [InputTextRules.required],
        ),
        // END: NAME

        // START: NUMBER
        InputText(
          formHelpers: c.certificateTraineForm,
          name: kLicenseNumber,
          isSmall: true,
          controller: c.certificateTraineForm.getTextController(kLicenseNumber),
          label: 'Nomor',
          placeholder: 'Masukkan Nomor',
          rules: const [InputTextRules.required],
        ),
        // END: NUMBER

        // START: START DATE
        InputDate(
          name: kEffectiveDate,
          withBottomSheet: true,
          rules: const [InputDateRules.required],
          label: 'Tahun',
          isSmall: true,
          formHelpers: c.certificateTraineForm,
          value: c.certificateTraineForm.getDateValues(kEffectiveDate),
          placeholder: 'Pilih Tanggal',
        ),
        // END: START DATE

        // START: END DATE
        InputDate(
          name: kExpiryDate,
          withBottomSheet: true,
          rules: const [InputDateRules.required],
          label: 'Berlaku Hingga',
          isSmall: true,
          formHelpers: c.certificateTraineForm,
          value: c.certificateTraineForm.getDateValues(kExpiryDate),
          placeholder: 'Pilih Tanggal',
        ),
        // END: END DATE

        // START: FILE
        InputFiles(
          label: 'File Pendukung',
          disabled: !c.isSipActive.value,
          maxFileSizeMB: 5,
          rules: const [InputFileType.pdf],
          name: kFileId,
          values: c.certificateTraineForm.getFileValues(kFileId),
          formHelpers: c.certificateTraineForm,
        ),
        // END: FILE
      ];
    }

    List<Widget> previewWidget() {
      return [
        Obx(
          () => Text2Row(
            title: 'Jenis',
            value: c.certificateTraineForm
                    .getComboBoxValues(kTypeCertificateTraine)
                    .isNotEmpty
                ? c.certificateTraineForm
                    .getComboBoxValues(kTypeCertificateTraine)[0]
                    .label
                : '-',
          ),
        ),
        Obx(
          () => Text2Row(
            title: 'Nama',
            value: c.certificateTraineName.value,
          ),
        ),
        Obx(
          () => Text2Row(
            title: 'Nomor',
            value: c.certificateTraineNumb.value,
          ),
        ),
        Obx(
          () => Text2Row(
            title: 'Tahun',
            value: getCurrentDateWithoutDayWeek(
                date: c.certificateTraineForm
                    .getDateValues(kEffectiveDate)
                    .value),
          ),
        ),
        Obx(
          () => Text2Row(
            title: 'Berlaku Hingga',
            value: getCurrentDateWithoutDayWeek(
                date: c.certificateTraineForm.getDateValues(kExpiryDate).value),
          ),
        ),
        Obx(
          () => Text2RowPdf(
              title: 'File Pendukung',
              url: c.certificateTraineForm.getFileValues(kFileId).isNotEmpty
                  ? c.certificateTraineForm.getFileValues(kFileId)[0].url
                  : null,
              name: c.certificateTraineForm.getFileValues(kFileId).isNotEmpty
                  ? c.certificateTraineForm.getFileValues(kFileId)[0].label
                  : null),
        ),
      ];
    }

    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:
            queryParams['preview'] != null ? previewWidget() : formWidget());
  }
}

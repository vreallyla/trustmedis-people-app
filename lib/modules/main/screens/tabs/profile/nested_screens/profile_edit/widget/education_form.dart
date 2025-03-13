import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';

class EducationDetail extends StatelessWidget {
  const EducationDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileEditController>();

    final kCertificatePictureID = ProfileDetailVars.kCertificatePictureID;
    final kEducationLevel = ProfileDetailVars.kEducationLevel;
    final kGraduationYear = ProfileDetailVars.kGraduationYear;
    final kMajor = ProfileDetailVars.kMajor;
    final kUniversityID = ProfileDetailVars.kUniversityID;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // START: INPUT EDUCATION LEVEL
        InputComboBox(
          label: 'Jenjang',
          placeholder: 'Pilih Jenjang',
          rules: const [InputComboBoxRules.required],
          name: kEducationLevel,
          formHelpers: c.educationForm,
          values: c.educationForm.getComboBoxValues(kEducationLevel),
          isSmall: true,
          data: ProfileDetailVars()
              .educationLevelOpts
              .map((e) => ComboBoxModel(value: e, label: e))
              .toList(),
        ),
        // END: INPUT EDUCATION LEVEL

        // START: INPUT UNIVERSITY
        InputComboBox(
          label: 'Institute Pendidikan',
          placeholder: 'Pilih Institute Pendidikan',
          rules: const [InputComboBoxRules.required],
          name: kUniversityID,
          formHelpers: c.educationForm,
          values: c.educationForm.getComboBoxValues(kUniversityID),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
                valueKey: 'id',
                labelKey: 'name',
                data: await c.fetchUniversities(q));
          },
        ),
        // END: INPUT UNIVERSITY

        // START: MAJOR
        InputText(
          formHelpers: c.educationForm,
          name: kMajor,
          isSmall: true,
          controller: c.educationForm.getTextController(kMajor),
          label: 'Jurusan',
          placeholder: 'Masukkan Jurusan',
          rules: const [InputTextRules.required],
        ),
        // END: MAJOR

        // START: GRADUATION YEAR
        InputText(
          formHelpers: c.educationForm,
          name: kGraduationYear,
          isSmall: true,
          controller: c.educationForm.getTextController(kGraduationYear),
          label: 'Tahun Lulus',
          type: InputTextType.number,
          placeholder: 'Masukkan Tahun Lulus',
          rules: const [InputTextRules.required],
        ),
        // END: GRADUATION YEAR

        // START: FILE
        InputFiles(
          label: 'File Pendukung',
          rules: const [InputFileType.pdf],
          maxFileSizeMB: 5,
          name: kCertificatePictureID,
          values: c.educationForm.getFileValues(kCertificatePictureID),
          formHelpers: c.educationForm,
        ),
        // END: FILE
      ],
    );
  }
}

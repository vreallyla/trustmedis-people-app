import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';

class FamilyForm extends StatelessWidget {
  const FamilyForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileEditController>();

    final kChildNumber = ProfileDetailVars.kChildNumber;
    final kDateOfBirth = ProfileDetailVars.kDateOfBirth;
    final kMaritalStatus = ProfileDetailVars.kMaritalStatus;
    final kMemberStatus = ProfileDetailVars.kMemberStatus;
    final kFamilyName = ProfileDetailVars.kFamilyName;
    final kNik = ProfileDetailVars.kNik;
    final kOccupation = ProfileDetailVars.kOccupation;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // START: NIK
        InputText(
          formHelpers: c.familyForm,
          name: kNik,
          isSmall: true,
          controller: c.familyForm.getTextController(kNik),
          label: 'NIK',
          placeholder: 'Masukkan NIK',
          rules: const [InputTextRules.required],
        ),
        // END: NIK

        // START: NAME
        InputText(
          formHelpers: c.familyForm,
          name: kFamilyName,
          isSmall: true,
          controller: c.familyForm.getTextController(kFamilyName),
          label: 'Nama',
          placeholder: 'Masukkan Nama',
          rules: const [InputTextRules.required],
        ),
        // END: NAME

        // START: DOB
        InputDate(
          name: kDateOfBirth,
          withBottomSheet: true,
          rules: const [InputDateRules.required],
          label: 'Tanggal Lahir',
          isSmall: true,
          formHelpers: c.familyForm,
          value: c.familyForm.getDateValues(kDateOfBirth),
          placeholder: 'Pilih Tanggal',
        ),
        // END: DOB

        Row(
          children: [
            Expanded(
              // START: INPUT STATUS
              child: InputComboBox(
                label: 'Status Anggota',
                placeholder: 'Pilih',
                rules: const [InputComboBoxRules.required],
                name: kMemberStatus,
                formHelpers: c.familyForm,
                values: c.familyForm.getComboBoxValues(kMemberStatus),
                isSmall: true,
                data: ProfileDetailVars()
                    .memberOpts
                    .map<ComboBoxModel>(((e) => ComboBoxModel(
                          value: e,
                          label: e,
                        )))
                    .toList(),
              ),
            ),
            // END: INPUT STATUS
            const MSpacingGap(
              level: SpacingLevel.l2,
              symmetric: MSpacingType.horizontal,
            ),
            // START: CHILD NUMBER
            Expanded(
              child: Obx(
                () => InputText(
                  disabled: c.isDisabledChildNumb.value,
                  formHelpers: c.familyForm,
                  type: InputTextType.number,
                  name: kChildNumber,
                  isSmall: true,
                  controller: c.familyForm.getTextController(kChildNumber),
                  label: 'Anak ke-',
                  placeholder: 'Masukkan Angka',
                  rules: c.isDisabledChildNumb.value
                      ? []
                      : const [InputTextRules.required],
                ),
              ),
            ),
            // END: CHILD NUMBER
          ],
        ),

        // START: OCCUPATION
        InputText(
          formHelpers: c.familyForm,
          name: kOccupation,
          isSmall: true,
          controller: c.familyForm.getTextController(kOccupation),
          label: 'Pekerjaan',
          placeholder: 'Masukkan Pekerjaan',
          rules: const [InputTextRules.required],
        ),
        // END: OCCUPATION

        // START: INPUT COUNTRY
        InputComboBox(
          label: 'Status Perkawinan',
          placeholder: 'Pilih',
          rules: const [InputComboBoxRules.required],
          name: kMaritalStatus,
          formHelpers: c.familyForm,
          values: c.familyForm.getComboBoxValues(kMaritalStatus),
          isSmall: true,
          data: ProfileDetailVars()
              .maritalOpts
              .map<ComboBoxModel>(((e) => ComboBoxModel(
                    value: e,
                    label: e,
                  )))
              .toList(),
        ),
        // END: INPUT COUNTRY
      ],
    );
  }
}

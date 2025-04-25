import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';

class BiodataForm extends StatelessWidget {
  const BiodataForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileEditController>();

    final kEmployeNumb = ProfileDetailVars.kEmployeNumb;
    final kName = ProfileDetailVars.kName;
    final kPlaceOfBirth = ProfileDetailVars.kPlaceOfBirth;
    final kDateofBirth = ProfileDetailVars.kDateofBirth;
    final kAge = ProfileDetailVars.kAge;
    final kLaguage = ProfileDetailVars.kLaguage;
    final kReligion = ProfileDetailVars.kReligion;
    final kNationlity = ProfileDetailVars.kNationlity;
    final kRace = ProfileDetailVars.kRace;
    final kBranch = ProfileDetailVars.kBranch;
    final kgender = ProfileDetailVars.kgender;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // START: EMPLOYEE CODE
        InputText(
          formHelpers: c.biodataForm,
          name: kEmployeNumb,
          isSmall: true,
          controller: c.biodataForm.getTextController(kEmployeNumb),
          label: 'No. Pegawai',
          disabled: true,
        ),
        // END: EMPLOYEE CODE

        // START: EMPLOYEE NAME
        InputText(
          formHelpers: c.biodataForm,
          name: kName,
          isSmall: true,
          controller: c.biodataForm.getTextController(kName),
          label: 'Nama Pegawai',
          rules: const [InputTextRules.required],
        ),
        // END: EMPLOYEE NAME

        // START: INPUT PLACE OF BIRTH
        InputComboBox(
          label: 'Tempat Lahir',
          placeholder: 'Pilih Kota',
          rules: const [InputComboBoxRules.required],
          name: kPlaceOfBirth,
          formHelpers: c.biodataForm,
          values: c.biodataForm.getComboBoxValues(kPlaceOfBirth),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
              valueKey: 'kota_id',
              labelKey: 'kota_nama',
              data: await c.fetchCities(
                q: q == '' ? null : q,
                withProvince: false,
              ),
            );
          },
        ),
        // END: INPUT PLACE OF BIRTH

        // START: DOB
        InputDate(
          name: kDateofBirth,
          withBottomSheet: true,
          lastDate: dateAddTime(from: DateTime.now()),
          rules: const [InputDateRules.required],
          label: 'Tanggal Lahir',
          isSmall: true,
          formHelpers: c.biodataForm,
          value: c.biodataForm.getDateValues(kDateofBirth),
          placeholder: 'Pilih Tanggal',
        ),
        // END: DOB

        // START: AGE
        InputText(
          formHelpers: c.biodataForm,
          name: kAge,
          isSmall: true,
          controller: c.biodataForm.getTextController(kAge),
          label: 'Umur',
          disabled: true,
        ),
        // END: AGE

        // START: INPUT LANGUAGE
        InputComboBox(
          label: 'Bahasa',
          placeholder: 'Pilih Bahasa',
          rules: const [InputComboBoxRules.required],
          name: kLaguage,
          hideSearchInput: true,
          formHelpers: c.biodataForm,
          values: c.biodataForm.getComboBoxValues(kLaguage),
          isSmall: true,
          data: [
            ComboBoxModel(
              value: "Bahasa Indonesia",
              label: "Bahasa Indonesia",
            ),
            ComboBoxModel(
              value: "English",
              label: "English",
            ),
            ComboBoxModel(
              value: "Melayu",
              label: "Melayu",
            ),
          ],
        ),
        // END: INPUT LANGUAGE

        // START: INPUT RELIGION
        InputComboBox(
          label: 'Agama',
          placeholder: 'Pilih Agama',
          rules: const [InputComboBoxRules.required],
          name: kReligion,
          formHelpers: c.biodataForm,
          values: c.biodataForm.getComboBoxValues(kReligion),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
                valueKey: 'agama_id',
                labelKey: 'agama_nama',
                data: await c.fetchReligions(q));
          },
        ),
        // END: INPUT RELIGION

        // START: INPUT NATIONALITY
        InputComboBox(
          label: 'Kewarganegaraan',
          hideSearchInput: true,
          placeholder: 'Pilih Kewarganegaraan',
          rules: const [InputComboBoxRules.required],
          name: kNationlity,
          formHelpers: c.biodataForm,
          values: c.biodataForm.getComboBoxValues(kNationlity),
          isSmall: true,
          data: [
            ComboBoxModel(
              value: "Indonesia",
              label: "Indonesia",
            ),
          ],
        ),
        // END: INPUT NATIONALITY

        // START: INPUT RELIGION
        InputComboBox(
          label: 'Suku',
          placeholder: 'Pilih Suku',
          rules: const [InputComboBoxRules.required],
          name: kRace,
          formHelpers: c.biodataForm,
          values: c.biodataForm.getComboBoxValues(kRace),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
                valueKey: 'suku_id',
                labelKey: 'suku_nama',
                data: await c.fetchRaces(q));
          },
        ),
        // END: INPUT RELIGION

        // START: INPUT BRANCH
        InputComboBox(
          label: 'Lokasi Unit Kerja',
          placeholder: 'Pilih Unit Kerja',
          rules: const [InputComboBoxRules.required],
          name: kBranch,
          formHelpers: c.biodataForm,
          values: c.biodataForm.getComboBoxValues(kBranch),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
                valueKey: 'id',
                labelKey: 'nama',
                data: await c.fetchBranches(q));
          },
        ),
        // END: INPUT BRANCH

        // START: GENDER
        InputText(
          formHelpers: c.biodataForm,
          name: kgender,
          isSmall: true,
          withoutEnterSpace: true,
          controller: c.biodataForm.getTextController(kgender),
          label: 'Jenis Kelamin',
          disabled: true,
        ),
        // END: GENDER
      ],
    );
  }
}

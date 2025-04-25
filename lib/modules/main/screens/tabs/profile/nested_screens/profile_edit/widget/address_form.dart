import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_title.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';

class AddressForm extends StatelessWidget {
  const AddressForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileEditController>();

    final kCountry = ProfileDetailVars.kCountry;
    final kProvicen = ProfileDetailVars.kProvicen;
    final kCity = ProfileDetailVars.kCity;
    final kDistrict = ProfileDetailVars.kDistrict;
    final kSubDistrict = ProfileDetailVars.kSubDistrict;
    final kAddress = ProfileDetailVars.kAddress;
    final kRt = ProfileDetailVars.kRt;
    final kRw = ProfileDetailVars.kRw;
    final kPostCode = ProfileDetailVars.kPostCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // TITTLE
        const MTitle(value: 'Alamat'),

        // START: INPUT COUNTRY
        InputComboBox(
          label: 'Negara',
          placeholder: 'Pilih Negara',
          rules: const [InputComboBoxRules.required],
          name: kCountry,
          formHelpers: c.addressForm,
          values: c.addressForm.getComboBoxValues(kCountry),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
                valueKey: 'negara_id',
                labelKey: 'negara_nama',
                data: await c.fetchCountries(q));
          },
        ),
        // END: INPUT COUNTRY

        // START: INPUT PROVINCE
        InputComboBox(
          label: 'Provinsi',
          placeholder: 'Pilih Provinsi',
          rules: const [InputComboBoxRules.required],
          name: kProvicen,
          formHelpers: c.addressForm,
          values: c.addressForm.getComboBoxValues(kProvicen),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
              valueKey: 'propinsi_id',
              labelKey: 'propinsi_nama',
              data: await c.fetchProvinces(q),
            );
          },
        ),
        // END: INPUT PROVINCE

        // START: INPUT CITY
        InputComboBox(
          label: 'Kota',
          placeholder: 'Pilih Kota',
          rules: const [InputComboBoxRules.required],
          name: kCity,
          formHelpers: c.addressForm,
          values: c.addressForm.getComboBoxValues(kCity),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
              valueKey: 'kota_id',
              labelKey: 'kota_nama',
              data: await c.fetchCities(
                q: q == '' ? null : q,
              ),
            );
          },
        ),
        // END: INPUT CITY

        // START: INPUT DISTRICT
        InputComboBox(
          label: 'Kecamatan',
          placeholder: 'Pilih Kecamatan',
          rules: const [InputComboBoxRules.required],
          name: kDistrict,
          formHelpers: c.addressForm,
          values: c.addressForm.getComboBoxValues(kDistrict),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
              valueKey: 'kecamatan_id',
              labelKey: 'kecamatan_nama',
              data: await c.fetchDistricts(q),
            );
          },
        ),
        // END: INPUT DISTRICT

        // START: ADDRESS
        InputText(
          formHelpers: c.addressForm,
          name: kAddress,
          isSmall: true,
          controller: c.addressForm.getTextController(kAddress),
          label: 'Jalan',
          rules: const [InputTextRules.required],
        ),
        // END: ADDRESS

        // START: INPUT SUBDISTRICT
        InputComboBox(
          label: 'Kelurahan',
          placeholder: 'Pilih Kelurahan',
          rules: const [InputComboBoxRules.required],
          name: kSubDistrict,
          formHelpers: c.addressForm,
          values: c.addressForm.getComboBoxValues(kSubDistrict),
          isSmall: true,
          onFilter: (q, __) async {
            return ComboBoxModel.parseFromMap(
                valueKey: 'kelurahan_id',
                labelKey: 'kelurahan_nama',
                data: await c.fetchSubDistricts(q));
          },
        ),
        // END: INPUT SUBDISTRICT

        Row(
          children: [
            // START: RT
            Expanded(
              child: InputText(
                formHelpers: c.addressForm,
                name: kRt,
                isSmall: true,
                controller: c.addressForm.getTextController(kRt),
                label: 'RT',
                rules: const [InputTextRules.required],
              ),
            ),
            // END: RT

            const MSpacingGap(
              level: SpacingLevel.l2,
              symmetric: MSpacingType.horizontal,
            ),

            // START: RW
            Expanded(
              child: InputText(
                formHelpers: c.addressForm,
                name: kRw,
                isSmall: true,
                controller: c.addressForm.getTextController(kRw),
                label: 'RW',
                rules: const [InputTextRules.required],
              ),
            ),
            // END: RW
          ],
        ),

        // START: ADDRESS
        InputText(
          formHelpers: c.addressForm,
          name: kPostCode,
          isSmall: true,
          controller: c.addressForm.getTextController(kPostCode),
          label: 'Kode Pos',
          rules: const [InputTextRules.required],
        ),
        // END: ADDRESS
      ],
    );
  }
}

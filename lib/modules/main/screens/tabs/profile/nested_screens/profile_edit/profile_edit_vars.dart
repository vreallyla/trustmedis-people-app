import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';

class ProfileEditVars {
  FormHelpers biodata = FormHelpers(formData: {
    ProfileDetailVars.kEmployeNumb: TextEditingController().obs,
    ProfileDetailVars.kName: TextEditingController().obs,
    ProfileDetailVars.kPlaceOfBirth: <ComboBoxModel>[].obs,
    // ignore: unnecessary_cast
    ProfileDetailVars.kDateofBirth: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kAge: TextEditingController().obs,
    ProfileDetailVars.kLaguage: <ComboBoxModel>[].obs,
    ProfileDetailVars.kReligion: <ComboBoxModel>[].obs,
    ProfileDetailVars.kNationlity: <ComboBoxModel>[].obs,
    ProfileDetailVars.kRace: <ComboBoxModel>[].obs,
    ProfileDetailVars.kBranch: <ComboBoxModel>[].obs,
    ProfileDetailVars.kgender: TextEditingController().obs,
  });
}

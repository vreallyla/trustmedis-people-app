// ignore_for_file: unnecessary_cast

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_confirm_model.dart';
import 'package:trustmedis_careezy/common/queries/profile_query.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_preview_old/profile_preview_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_preview_old/profile_preview_vars.dart';

class ProfileEditOldController extends GetxController {
  final previewC = Get.find<ProfilePreviewController>();
  final loadingC = Get.find<LoadingController>();

  final vars = ProfilePreviewVars().obs;
  final graphql = GraphQLHelper();

  String loadingPrevKey = LoadingKeys.preview;
  bool loadingPrev() => loadingC.getVars(loadingPrevKey);

  String loadingSubmitKey = LoadingKeys.submit;
  bool loadingSubmit() => loadingC.getVars(loadingSubmitKey);

  final formHelpers = FormHelpers(formData: {
    ProfilePreviewVars.kEmployeNumb: TextEditingController().obs,
    ProfilePreviewVars.kName: TextEditingController().obs,
    ProfilePreviewVars.kDateofBirth:
        (DateTime.now() as DateTime?).obs as Rx<DateTime?>,
    ProfilePreviewVars.kAge: TextEditingController().obs,
    ProfilePreviewVars.kPhoneNumber: TextEditingController().obs,
    ProfilePreviewVars.kEmail: TextEditingController().obs,
  });

  @override
  void onReady() {
    loadData();
    super.onReady();
  }

  Future<void> loadData() async {
    if (loadingPrev()) return;

    final fetch = await graphql.run(
      ProfileQuery.details,
      loadingKey: loadingPrevKey,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;

    final employee = response['pegawai'] ?? {};
    final String? email = employee['pegawaiEmail'];
    final String? name = employee['pegawaiNama'];
    final String? nik = employee['pegawaiNomor'];
    final String? phone = employee['pegawaiHp'];
    final String? age = employee['umur'];
    final DateTime? dob = employee['pegawaiTglLahir'] is String
        ? DateTime.parse(employee['pegawaiTglLahir'])
        : null;

    vars.value.updateData({
      ProfilePreviewVars.kEmployeNumb: nik,
      ProfilePreviewVars.kName: name,
      ProfilePreviewVars.kDateofBirth: dob != null ? (dob).toString() : null,
      ProfilePreviewVars.kAge: age,
      ProfilePreviewVars.kPhoneNumber: phone,
      ProfilePreviewVars.kEmail: email,
    });

    formHelpers.getTextController(ProfilePreviewVars.kEmployeNumb).text =
        nik ?? '';
    formHelpers.getTextController(ProfilePreviewVars.kName).text = name ?? '';
    formHelpers.getTextController(ProfilePreviewVars.kAge).text = age ?? '';
    formHelpers.getTextController(ProfilePreviewVars.kPhoneNumber).text =
        phone ?? '';
    formHelpers.getTextController(ProfilePreviewVars.kEmail).text = email ?? '';
    formHelpers.getDateValues(ProfilePreviewVars.kDateofBirth).value = dob;
  }

  Future<void> onSubmit() async {
    if (!formHelpers.isValidateValid() || loadingSubmit() || loadingPrev()) {
      return;
    }

    Map<String, String> variables = {
      'employee_number':
          formHelpers.getTextController(ProfilePreviewVars.kEmployeNumb).text,
      'name': formHelpers.getTextController(ProfilePreviewVars.kName).text,
      'date_of_birth': formHelpers
          .getDateValues(ProfilePreviewVars.kDateofBirth)
          .toString()
          .split(' ')[0],
      'phone_number':
          formHelpers.getTextController(ProfilePreviewVars.kPhoneNumber).text,
      'email': formHelpers.getTextController(ProfilePreviewVars.kEmail).text,
    };

    final fetch = await graphql.run(
      ProfileQuery.updateProfile,
      loadingKey: loadingSubmitKey,
      variables: variables,
      validateKey: formHelpers.getParentValidateKey(),
    );

    if (fetch == null) return;

    Get.back(result: true);
  }

  bool formHasChange() {
    return formHelpers.isAlReadyChanges({
      ProfilePreviewVars.kEmployeNumb:
          vars.value.getValue(ProfilePreviewVars.kEmployeNumb),
      ProfilePreviewVars.kName: vars.value.getValue(ProfilePreviewVars.kName),
      ProfilePreviewVars.kDateofBirth:
          vars.value.getValue(ProfilePreviewVars.kDateofBirth),
      ProfilePreviewVars.kPhoneNumber:
          vars.value.getValue(ProfilePreviewVars.kPhoneNumber),
      ProfilePreviewVars.kEmail: vars.value.getValue(ProfilePreviewVars.kEmail),
    });
  }

  void closeScreen() {
    if (formHasChange()) {
      DialogHelpers().confirm(
        DialogConfirmModel(
          isDanger: true,
          title: 'Data has changed',
          message:
              'Are you sure you want to close the screen? Input data will be lost',
          onConfirmed: () {
            Get.offAndToNamed(RouteKeys().profilePreview);
          },
        ),
      );
    } else {
      Get.back();
    }
  }
}

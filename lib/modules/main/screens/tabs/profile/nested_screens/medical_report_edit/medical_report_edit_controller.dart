// ignore_for_file: unnecessary_cast

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_confirm_model.dart';
import 'package:trustmedis_careezy/common/queries/profile_query.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/medical_report/medical_report_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/medical_report/medical_report_vars.dart';

class MedicalReportEditController extends GetxController {
  final previewC = Get.find<MedicalReportController>();
  final loadingC = Get.find<LoadingController>();

  final vars = MedicalReportVars().obs;
  final graphql = GraphQLHelper();

  String loadingPrevKey = LoadingKeys.preview;
  bool loadingPrev() => loadingC.getVars(loadingPrevKey);

  String loadingSubmitKey = LoadingKeys.submit;
  bool loadingSubmit() => loadingC.getVars(loadingSubmitKey);

  final formHelpers = FormHelpers(formData: {
    MedicalReportVars.kBlood: <ComboBoxModel>[].obs,
  });

  @override
  void onReady() {
    loadData();
    super.onReady();
  }

  // blood opts
  List<ComboBoxModel> geBloodOpts() {
    return [
      ComboBoxModel(value: 'A', label: 'A'),
      ComboBoxModel(value: 'A-', label: 'A-'),
      ComboBoxModel(value: 'A+', label: 'A+'),
      ComboBoxModel(value: 'AB', label: 'AB'),
      ComboBoxModel(value: 'AB-', label: 'AB-'),
      ComboBoxModel(value: 'AB+', label: 'AB+'),
      ComboBoxModel(value: 'B', label: 'B'),
      ComboBoxModel(value: 'B-', label: 'B-'),
      ComboBoxModel(value: 'B+', label: 'B+'),
      ComboBoxModel(value: 'O', label: 'O'),
      ComboBoxModel(value: 'O-', label: 'O-'),
      ComboBoxModel(value: 'O+', label: 'O+'),
    ];
  }

  Future<void> loadData() async {
    if (loadingPrev()) return;

    final fetch = await graphql.run(
      ProfileQuery.medicalReport,
      loadingKey: loadingPrevKey,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;

    final employee = response['pegawai'] ?? {};
    final blood = employee['pegawaiGolDarah'];

    final List<ComboBoxModel> selectComboBox =
        geBloodOpts().where((element) => element.value == blood).toList();

    vars.value.updateData({
      MedicalReportVars.kBlood:
          selectComboBox.map((e) => e.toMap).toList().toString(),
    });

    formHelpers.getComboBoxValues(MedicalReportVars.kBlood).value =
        selectComboBox;
  }

  Future<void> onSubmit() async {
    if (!formHelpers.isValidateValid() || loadingSubmit() || loadingPrev()) {
      return;
    }

    Map<String, String> variables = {
      'blood': formHelpers.getComboBoxValues(MedicalReportVars.kBlood)[0].value,
    };

    final fetch = await graphql.run(
      ProfileQuery.updateMedicalReport,
      loadingKey: loadingSubmitKey,
      variables: variables,
      validateKey: formHelpers.getParentValidateKey(),
    );

    if (fetch == null) return;

    Get.back(result: true);
  }

  bool formHasChange() {
    return formHelpers.isAlReadyChanges({
      MedicalReportVars.kBlood: vars.value.getValue(MedicalReportVars.kBlood),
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
            Get.offAndToNamed(RouteKeys().medicalReportPreview);
          },
        ),
      );
    } else {
      Get.back();
    }
  }
}

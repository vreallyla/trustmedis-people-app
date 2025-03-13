import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/queries/profile_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/medical_report/medical_report_vars.dart';

class MedicalReportController extends GetxController {
  final vars = MedicalReportVars().obs;

  final graphql = GraphQLHelper();

  final loadingC = Get.find<LoadingController>();
  final loadingKey = LoadingKeys.preview;

  @override
  void onInit() {
    loadingC.setTrue(loadingKey);
    super.onInit();
  }

  @override
  void onReady() {
    getProfiles();

    super.onReady();
  }

  Future<void> getProfiles() async {
    final fetch = await graphql.run(
      ProfileQuery.medicalReport,
      loadingKey: loadingKey,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;

    final employee = response['pegawai'] ?? {};
    final blood = employee['pegawaiGolDarah'];

    vars.value.updateData({
      MedicalReportVars.kBlood: blood ?? '-',
    });
  }

  Future<void> onEdit() async {
    final resp = await Get.toNamed(RouteKeys().medicalReportEdit);

    if (resp == true) {
      ToastHelpers().run(ToastMessageModel(
          message: Message.update('medical report'),
          typeMsg: ToastMessageType.success));
    }
  }

  bool isLoading() => loadingC.getVars(loadingKey);
}

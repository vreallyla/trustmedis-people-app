import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/queries/profile_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/permission_confirm/permission_confirm_vars.dart';
import 'package:intl/intl.dart';

class PermissionConfirmController extends GetxController {
  final vars = PermissionConfirmVars().obs;

  final graphql = GraphQLHelper();

  final authC = Get.find<AuthCredentialController>();

  final loadingC = Get.find<LoadingController>();
  final loadingKey = LoadingKeys.preview;
  bool isLoading() => loadingC.getVars(loadingKey);

  @override
  void onReady() {
    // getProfiles();

    super.onReady();
  }

  Future<void> getProfiles() async {
    final fetch = await graphql.run(
      ProfileQuery.details,
      loadingKey: loadingKey,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;

    final employee = response['pegawai'] ?? {};
    final String? email = employee['pegawaiEmail'];
    final name = employee['pegawaiNama'];
    final nik = employee['pegawaiNomor'];
    final phone = employee['pegawaiHp'];
    final String? age = employee['umur'];
    final String dob = employee['pegawaiTglLahir'] is String
        ? DateFormat.yMMMMd()
            .format(DateTime.parse(employee['pegawaiTglLahir']))
        : '-';

    vars.value.updateData({
      PermissionConfirmVars.kEmployeNumb: nik ?? '-',
      PermissionConfirmVars.kName: name ?? '-',
      PermissionConfirmVars.kDateofBirth: dob,
      PermissionConfirmVars.kAge: age ?? '-',
      PermissionConfirmVars.kPhoneNumber: phone ?? '-',
      PermissionConfirmVars.kEmail: email ?? '-',
    });

    authC.vars.update((val) {
      val?.employeeName = name;
      val?.email = email;
    });
  }

  Future<void> onEdit() async {
    final resp = await Get.toNamed(RouteKeys().profileEdit);

    if (resp == true) {
      ToastHelpers().run(ToastMessageModel(
          message: Message.update('profile'),
          typeMsg: ToastMessageType.success));

      getProfiles();
    }
  }
}

import 'dart:async';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/config.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/models/role_model.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/notification_helpers.dart';

class SplashScreenController extends GetxController {
  // auth controller
  final authC = Get.find<AuthCredentialController>();

  final Rx<Map<String, dynamic>?> notifPayload = null.obs;

  final Duration delayTime =
      Duration(milliseconds: !Config.isDev ? 1200 : 2000);
  final Duration fadeTime = const Duration(milliseconds: 400);

  // local storage controller
  final storageC = StorageController();

// graphql utils
  final graphql = GraphQLHelper();

  final RxDouble switchFade = 0.0.obs;

  // delay redirect to next screen
  Timer? timer;

  @override
  void onInit() {
    // switch show onboarding when relaunch
    storageC.changeFirstLaunched(true);
    super.onInit();
  }

  @override
  void onReady() {
    switchFade.value = 1;
    Logger().info('run ready');

    // check state app runner -> onboarding | login | main
    timer = Timer(delayTime, () {
      final token = storageC.getToken();
      Logger().info('run checker');

      // if (storageC.isFirstLaunched()) {
      //   Get.offAllNamed(RouteKeys().onboarding);
      // } else {
      if (token == null) {
        Get.offAllNamed(RouteKeys().auth);
      } else {
        getProfiles(token);
      }
      // }
    });

    super.onReady();
  }

  @override
  void onClose() {
    // close timer
    if (timer != null) timer!.cancel();
    super.onClose();
  }

  /// check auth valid -> save profile data to statemanagement
  Future<void> getProfiles(String token) async {
    final String? branchCode = storageC.getBranch();

    // if (branchCode == null || !BranchModel().checkBranchValid(branchCode)) {
    //   Get.offAllNamed(RouteKeys().auth);
    // }

    Logger().info(branchCode, title: 'branch info');
    Logger().info(token, title: 'token info');

    try {
      /// manually adding headers
      /// -> token & branchcode aren't init to statemanagement
      final fetch = await graphql.run(
        AuthQuery.check,
        useToken: false,
        useBranch: false,
        headers: {
          'Authorization': 'Bearer $token',
          'x-client-code': branchCode!,
        },
      );

// handle null reponse
      if (fetch == null) return;

      // define vars
      final Map<String, dynamic> response = fetch;

      final roles = response['peran'] is Map ? [response['peran']] : [];
      final employee = response['pegawai'] ?? {};
      final email = response['email'];
      final name = employee['pegawaiNama'];
      final nik = employee['pegawaiNomor'];
      // final photo = (fetch['profilePhotoFile'] ?? {})['pathUrl'];
      final photo = employee?['filePhoto']?['pathUrl'];
      final employeeId = response['pegawaiId'];

      // set to statemanagement
      authC.setAuth(
        token: token,
        employeeId: employeeId,
        name: name,
        email: email,
        nik: nik,
        photo: photo,
        branch: branchCode,
        roles: roles
            .whereType<Map>()
            .map((e) => RoleModel(code: e['kode'], name: e['nama']))
            .toList(),
      );

      // TODO: HANDLE REDIRECT FROM FCM

      if (notifPayload.value == null) {
        Get.offAllNamed(RouteKeys().main);
      } else {
        NotificationHelpers().onTapNotification(payload: notifPayload.value!);
      }
    } catch (msg) {
      authC.removeAuth();
      Get.offAllNamed(RouteKeys().auth);
    }
  }
}

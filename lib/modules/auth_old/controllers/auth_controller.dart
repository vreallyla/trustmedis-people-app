import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';

import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/models/role_model.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/branch_query.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/fcm_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_otp.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/modules/auth_old/widgets/forgot_password_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/auth_old/widgets/login_bottom_sheet.dart';
import 'package:trustmedis_careezy/common/utils/device_info_helpers.dart';

class AuthController extends GetxController {
  final onboardingCarouselIndex = 0.obs;

  final email = ''.obs;
  final password = ''.obs;
  final branch = ''.obs;

  // init graphql utils
  final gql = GraphQLHelper();

  final dialog = Get.find<DialogMessageConttroler>();
  final credential = Get.find<AuthCredentialController>();
  final loading = Get.find<LoadingController>();

  Future<bool> otpResend() async {
    final vars = {
      'email': email.value,
      'password': password.value,
    };

    try {
      await gql.run(
        AuthQuery.reqOtp,
        isMutate: true,
        variables: vars,
        useBranch: false,
        useToken: false,
        showError: false,
        headers: {
          'x-client-code': branch.value,
        },
      );

      DialogHelpers().run(
        DialogMessageModel(
          title: 'Berhasil Kirim Ulang OTP',
          message: 'Kode OTP baru berhasil dikirim. Silakan cek email Anda.',
          typeMsg: DialogMessageType.success,
          iconSvgPath: Assets.dialogOtpResend,
          canClose: false,
          buttonChild: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MText(
                text: 'Okay',
                color: Colors.white,
              ),
            ],
          ),
        ),
      );

      return true;
    } catch (e, trace) {
      await Sentry.captureException(
        e,
        stackTrace: trace,
      );
      DialogHelpers().run(
        DialogMessageModel(
          message: Message.warnGlobalMsg(),
          title: 'Kirim Ulang OTP Gagal',
          iconSvgPath: Assets.dialogRemove,
          typeMsg: DialogMessageType.error,
          buttonChild: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MText(
                text: 'Coba Lagi',
                color: Colors.white,
              ),
            ],
          ),
          onConfirmed: () {
            // Get.back();
          },
        ),
      );
      return false;
    }
  }

  Future<bool> otpSubmit(String otp) async {
    try {
      // exc: check branch code valid
      final String branchCode = branch.value;
      // if (!BranchModel().checkBranchValid(branchCode)) {
      //   Get.back();
      //   await Future.delayed(const Duration(milliseconds: 500));
      //   dialog.add(
      //     const DialogMessageModel(
      //       message: 'Cabang tidak terdaftar',
      //       typeMsg: DialogMessageType.error,
      //     ),
      //   );
      //   return false;
      // }

      // String? fcmCred = StorageController().getFcmCredentials();

      // // generate token fcm
      // if (fcmCred == null) {
      //   loading.setTrue(LoadingKeys.global);
      await FCMHelpers().getToken();
      await StorageController().setDeviceId();
      //   fcmCred = StorageController().getFcmCredentials();
      //   loading.setFalse(LoadingKeys.global);
      // }

      // graphql vars
      final vars = {
        'email': email.value,
        'password': password.value,
        'otp': otp,
        "deviceId": StorageController().getDeviceId(),
        "token": StorageController().getFcmCredentials(),
        "deviceInfo": await DeviceInfo.deviceName(),
      };

      ///  use graphql utils
      /// -> send login req.
      final fetch = await gql.run(
        AuthQuery.loginWithOtp,
        isMutate: true,
        variables: vars,
        useBranch: false,
        useToken: false,
        showError: false,
        headers: {
          'x-client-code': branchCode,
        },
      );

      // fetch null handle
      if (fetch == null) return false;

      // define vars
      final Map<String, dynamic> response = fetch;
      final token = response['token'];
      final user = response['user'] ?? {};
      final roles = user['peran'] is Map ? [user['peran']] : [];
      final employee = user['pegawai'] ?? {};
      final emailR = employee['pegawaiEmail'];
      final name = employee['pegawaiNama'];
      final nik = employee['pegawaiNomor'];
      final photo = user['profilePhotoUrl'];
      final errorMsg = response['message'];
      final employeeId = user['pegawaiId'];

      if (errorMsg != null) {
        Logger().error(errorMsg.toString(), title: 'error validate');

        return false;
      }

      // has token response
      // -> save to statemanagement
      // --> via credential controller
      else if (token != null) {
        // create datetime of last request jwt
        StorageController().setLastReqJwt();

        credential.setAuth(
          token: token,
          employeeId: employeeId,
          name: name,
          email: emailR,
          nik: nik,
          photo: photo,
          branch: branchCode,
          // ignore: unnecessary_type_check
          roles: roles is List
              ? roles
                  .whereType<Map>()
                  .map((e) => RoleModel(code: e['kode'], name: e['nama']))
                  .toList()
              : [],
        );
      }

      await Future.delayed(const Duration(milliseconds: 500));

      DialogHelpers().run(
        DialogMessageModel(
          message:
              'Sekarang Anda dapat menikmati semua fitur untuk pekerjaan sehari-hari Anda.',
          title: 'Berhasil Masuk',
          typeMsg: DialogMessageType.success,
          canClose: false,
          buttonChild: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MText(
                text: 'Mulai',
                color: Colors.white,
              ),
            ],
          ),
          onConfirmed: () {
            email.value = '';
            password.value = '';
            branch.value = '';
            Get.back();
            Get.offAllNamed(RouteKeys().main);
          },
        ),
      );

      return true;
    } catch (e, i) {
      await Sentry.captureException(
        e,
        stackTrace: i,
      );
      // todo:: show error dialog
      Logger().error({"error": e, "line": i, 'a': e.runtimeType, 'v': e is Map},
          title: 'login submit');

      DialogHelpers().run(
        DialogMessageModel(
          message: e is Map
              ? e['message'].length > 0
                  ? e['message']
                  : 'Kode OTP yang Anda masukkan salah. Silakan coba lagi.'
              : Message.warnGlobal(),
          title: 'OTP Salah',
          iconSvgPath: Assets.dialogRemove,
          typeMsg: DialogMessageType.error,
          buttonChild: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MText(
                text: 'Coba Lagi',
                color: Colors.white,
              ),
            ],
          ),
          onConfirmed: () {
            // Get.back();
          },
        ),
      );

      return false;
    }
  }

  Future<List> branchOpts() async {
    final fetch = await gql.run(
      BranchQuery.getOpts,
      loadingKey: LoadingKeys.submit,
      isMutate: true,
      useBranch: false,
      useToken: false,
      showError: false,
      showAll: true,
    );

    return (fetch != null ? fetch['data'] : []).toList();
  }

  openOtpForm() {
    Get.back();
    Get.bottomSheet(
        ButtomSheetOtp(
          onResend: otpResend,
          onSubmit: otpSubmit,
        ),
        isScrollControlled: true);
  }

  void showLoginBotomSheet() {
    email.value = '';
    password.value = '';
    branch.value = '';
    Get.bottomSheet(const LoginBottomSheet(), isScrollControlled: true);
  }

  void showForgotPasswordBotomSheet() {
    Get.back();
    Get.bottomSheet(
      ForgotPasswordBottomSheet(
        loadOpts: branchOpts,
      ),
      isScrollControlled: true,
    );
  }
}

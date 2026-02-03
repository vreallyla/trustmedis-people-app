import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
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
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_otp.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/utils/device_info_helpers.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:http/http.dart' as http;
import 'package:trustmedis_careezy/flavors.dart';

class AuthController extends GetxController {
  final onboardingCarouselIndex = 0.obs;

  final email = ''.obs;
  final password = ''.obs;
  final branch = ''.obs;
  final otpValue = TextEditingController().obs;
  final isOtpSubmitActive = true.obs;
  final isLoadedTnC = false.obs;
  final isRedirectToTnCPage = false.obs;

  final debug = ''.obs;

  final otpDurationInMinutes = 0.obs;

  final isResetOtp = false.obs;

  // init graphql utils
  final gql = GraphQLHelper();

  final dialog = Get.find<DialogMessageConttroler>();
  final credential = Get.find<AuthCredentialController>();
  final loading = Get.find<LoadingController>();

  final storageC = StorageController();

  @override
  void onReady() {
    fetchTncData();

    super.onReady();
  }

  Future<bool> otpResend() async {
    final vars = {
      'email': email.value,
      'password': password.value,
    };

    try {
      final fetch = await gql.run(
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

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return false;

      otpValue.value.text = '';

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
    } catch (e) {
      if (GetKeys.checkError(e)) return false;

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
    closeKeyboard();
    try {
      // exc: check branch code valid
      final String branchCode = branch.value;

      await StorageController().updateFcmCredentials();
      await StorageController().setDeviceId();

      final tokenFcm = StorageController().getFcmCredentials();

      // graphql vars - only include FCM data if token is available
      final Map<String, dynamic> vars = {
        'email': email.value,
        'password': password.value,
        'otp': otpValue.value.text,
      };

      // Only add FCM data if token is available
      if (tokenFcm != null) {
        try {
          vars['fcm'] = {
            "deviceId": StorageController().getDeviceId(),
            "token": tokenFcm,
            "deviceInfo": await DeviceInfo.deviceName(),
          };
          Logger().info('FCM token included in login request');
        } catch (e) {
          Logger().error('Error adding FCM data: $e');
          // Continue without FCM data
        }
      } else {
        Logger().info(
            'FCM token not available - login without notification support');
      }

      await Sentry.configureScope((scope) {
        scope.setUser(SentryUser(
          id: null,
          name: null,
          email: email.value,
          data: {
            'Branch': branchCode,
            'Url Endpoint': dotenv.env['GRAPHQL_URL'] ?? '',
            'FCM Available': (tokenFcm != null).toString(),
          },
          ipAddress: "{{auto}}",
        ));
      });

      ///  use graphql utils
      /// -> send login req.
      final fetch = await gql.run(
        AuthQuery.loginWithOtp,
        isMutate: true,
        variables: vars,
        useBranch: false,
        useToken: false,
        showQuery: true,
        showError: false,
        headers: {
          'x-client-code': branchCode,
        },
      );

      // fetch null handle
      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return false;

      // define vars
      final Map<String, dynamic> response = fetch;
      final token = response['token'];
      final user = response['user'] ?? {};
      final roles = user['peran'] is Map ? [user['peran']] : [];
      final employee = user['pegawai'] ?? {};
      final emailR = user['email'];
      final name = employee['pegawaiNama'];
      final nik = employee['pegawaiNomor'];
      // final photo = (user['profilePhotoFile'] ?? {})['pathUrl'];
      final errorMsg = response['message'];
      final employeeId = user['pegawaiId'];
      final photo = employee?['filePhoto']?['pathUrl'];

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

        await Sentry.configureScope((scope) {
          scope.setUser(SentryUser(
            id: employeeId.toString(),
            name: name,
            email: emailR,
            data: {
              'Branch': branchCode,
              'Url Endpoint': dotenv.env['GRAPHQL_URL'] ?? '',
            },
            ipAddress: "{{auto}}",
          ));
        });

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
      if (GetKeys.checkError(e)) return false;

      // todo:: show error dialog
      Logger().error({"error": e, "line": i, 'a': e.runtimeType, 'v': e is Map},
          title: 'login submit');

      await Sentry.captureException(e, stackTrace: i);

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

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['data'] ?? []).toList();
  }

  void openOtpForm() {
    Get.back();
    Get.bottomSheet(
        ButtomSheetOtp(
          onResend: otpResend,
          onSubmit: otpSubmit,
        ),
        isScrollControlled: true);
  }

  Future<void> fetchTncData() async {
    final tncData = storageC.getTncData();

    if (tncData == null) {
      Logger().info('TnC Data already loaded');
      isLoadedTnC.value = true;
      isRedirectToTnCPage.value = true;

      return;
    }

    if (dotenv.env['FE_URL'] == null) {
      isRedirectToTnCPage.value = false;
      isLoadedTnC.value = true;
    }

    final url = Uri.parse('${dotenv.env['FE_URL']}/data/docs/tnc');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        Logger().error('Version: ${jsonData['version']}');
        Logger().error('Updated At: ${jsonData['updatedAt']}');

        isRedirectToTnCPage.value = jsonData['version'] != tncData.version;
        isLoadedTnC.value = true;
      } else {
        throw ('Failed to load TnC data: ${response.statusCode}');
      }
    } catch (e, i) {
      isRedirectToTnCPage.value = true;
      isLoadedTnC.value = true;

      await Sentry.captureException(
        {
          'errors': e,
        },
        stackTrace: i,
      );
    }
  }
}

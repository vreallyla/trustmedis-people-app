import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/constants/validate_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/controllers/validate_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/branch_query.dart';
import 'package:trustmedis_careezy/common/queries/setting_query.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/modules/auth/controllers/auth_controller.dart';

class LoginController extends GetxController {
  // init statemanagement
  final credential = Get.find<AuthCredentialController>();
  final authC = Get.find<AuthController>();
  final dialog = Get.find<DialogMessageConttroler>();
  final loading = Get.find<LoadingController>();

  // form keys
  static String vUsername = 'email';
  static String vPassword = 'password';
  static String kBranch = 'branch';

  // init form hook -> utils
  final formHelpers = FormHelpers(formData: {
    vUsername: TextEditingController().obs,
    vPassword: TextEditingController().obs,
    kBranch: <ComboBoxModel>[].obs
  });

  // init validate vars + statemanagements
  final validate = Get.find<ValidateController>();
  final validateKey = ValidateKeys.loginForm;

  // init graphql utils
  final gql = GraphQLHelper();

  @override
  void onReady() {
    // change validate keys
    formHelpers.reset();
    formHelpers.setParentValidateKey(ValidateKeys.loginForm);

    super.onReady();
  }

  @override
  void onClose() {
    // run -> dispose listener
    formHelpers.dispose();

    formHelpers.removeValidate();
    super.onClose();
  }

  /// fetch to BE Event
  /// check acccess roles
  Future<void> send() async {
    // exc: invalid validate handdle
    if (!formHelpers.isValidateValid()) return;

    try {
      // graphql vars
      final vars = {
        'email': formHelpers.getTextController(LoginController.vUsername).text,
        'password':
            formHelpers.getTextController(LoginController.vPassword).text,
      };

      // exc: check branch code valid
      String? branchCode = (formHelpers.getComboBoxValues(kBranch).isNotEmpty)
          ? formHelpers.getComboBoxValues(kBranch)[0].value
          : '';

      ///  use graphql utils

      final [fetch, otpData] = await Future.wait([
        gql.run(
          AuthQuery.reqOtp,
          validateKey: formHelpers.getParentValidateKey(),
          loadingKey: LoadingKeys.submit,
          isMutate: true,
          variables: vars,
          useBranch: false,
          useToken: false,
          showError: false,
          headers: {
            // 'x-client-code': branchCode,
          },
        ),
        gql.run(
          SettingQuery.details,
          isMutate: true,
          variables: {
            'key': 'countdown_resend_otp',
          },
          useBranch: false,
          useToken: false,
          showError: false,
          headers: {
            // 'x-client-code': branchCode,
          },
        )
      ]);

      authC.otpDurationInMinutes.value = (otpData ?? {})['value'] != null
          ? int.parse((otpData ?? {})['value'].toString())
          : 1;

      Logger().info({'x-client-code': branchCode}, title: 'branch data');

      // fetch null handle
      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      // define vars
      final Map<String, dynamic> response = fetch;
      final isSuccess = response['__typename'] == 'RequestOtpResponse';

      if (isSuccess) {
        Logger()
            .info({vars["email"], vars['password']!}, title: 'login submit');
        authC.email.value = vars['email']!;
        authC.password.value = vars['password']!;
        authC.branch.value = branchCode;
      }

      DialogHelpers().run(
        DialogMessageModel(
          message: 'Cek email untuk melihat kode OTP.',
          title: 'Kode OTP Terkirim',
          typeMsg: DialogMessageType.success,
          iconSvgPath: Assets.dialogOtp,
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
          onConfirmed: () => Get.toNamed(RouteKeys().authOtp),
        ),
      );
    } catch (e) {
      if (GetKeys.checkError(e)) return;

      final [String? title, String? message] = e is Map &&
              e['message'] is String &&
              e['message'].toString().contains('|')
          ? e['message'].toString().split('|')
          : [null, null];

      String setTitle = 'Gagal Masuk';

      if (e is Map &&
          e['message'] is String &&
          e['message'].toString().contains('sesi aktif ditemukan')) {
        setTitle = 'Sesi Aktif ditemukan';
      } else if (e is Map &&
          e['message'] is String &&
          e['message']
              .toString()
              .contains('anda telah masuk dari perangkat lain')) {
        setTitle = 'Gagal Masuk';
      } else if (e is Map &&
          e['message'] is String &&
          e['message'].toString().contains(
              'Akun dengan email atau username yang dimasukkan tidak ditemukan')) {
        setTitle = 'Username/Email Tidak Terdaftar';
      } else if (e is Map &&
          e['message'] is String &&
          e['message'].toString().contains(
              'Password yang Anda masukkan tidak sesuai. Silakan coba lagi')) {
        setTitle = 'Kata Sandi Salah';
      } else if (e is Map &&
          e['message'] is String &&
          e['message'].toString().contains(
              'Username/Email dan Password tidak cocok. Periksa kembali data yang Anda masukkan')) {
        setTitle = 'Email dan Kata Sandi Salah';
      } else if (e is Map &&
          e['message'] is String &&
          e['message'].toString().contains('akun tidak ditemukan')) {
        setTitle = 'Akun Tidak Ditemukan';
      }

      DialogHelpers().run(
        DialogMessageModel(
          message: message ??
              (e is Map
                  ? e['message'] ?? Message.warnGlobal()
                  : Message.warnGlobal()),
          title: title ?? setTitle,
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
    }
  }

  Future<List> branchOpts() async {
    final fetch = await gql.run(
      BranchQuery.getOpts,
      validateKey: formHelpers.getParentValidateKey(),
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
}

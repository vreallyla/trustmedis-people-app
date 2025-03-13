import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';

class ForgotPasswordController extends GetxController {
  static String kEmail = 'email';
  static String kBranch = 'branch';
  static String kNewPassword = 'new_password';
  static String kReNewPassword = 'renew_password';

  final dialog = Get.find<DialogMessageConttroler>();

  // init graphql utils
  final gql = GraphQLHelper();

  final newPasswordForm = FormHelpers(formData: {
    kNewPassword: TextEditingController().obs,
    kReNewPassword: TextEditingController().obs,
  });

  final forgotPasswordForm = FormHelpers(formData: {
    kEmail: TextEditingController().obs,
    kBranch: <ComboBoxModel>[].obs
  });

  @override
  void onClose() {
    newPasswordForm.dispose();
    forgotPasswordForm.dispose();
    super.onClose();
  }

  Future<void> formSendEmailToCheck() async {
    if (!forgotPasswordForm.isValidateValid()) return;

    try {
      // graphql vars
      final vars = {
        'email': forgotPasswordForm.getTextController(kEmail).text,
      };

      // exc: check branch code valid
      // final String branchCode =
      //     forgotPasswordForm.getComboBoxValues(kBranch)[0].value;

      // if (!BranchModel().checkBranchValid(branchCode)) {
      //   dialog.add(
      //     const DialogMessageModel(
      //       message: 'Cabang tidak terdaftar',
      //       typeMsg: DialogMessageType.error,
      //     ),
      //   );
      //   return;
      // }

      ///  use graphql utils
      final fetch = await gql.run(
        AuthQuery.reqResetPassword,
        validateKey: forgotPasswordForm.getParentValidateKey(),
        loadingKey: LoadingKeys.submit,
        isMutate: true,
        variables: vars,
        useBranch: false,
        useToken: false,
        showError: false,
        headers: {
          // 'x-client-code': branchCode,
        },
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      // Logger().info({'x-client-code': branchCode}, title: 'branch data');

      // DIALOG: VALID EMAIL -> OPEN OTP FORM
      DialogHelpers().run(
        DialogMessageModel(
          message: 'Cek email Anda untuk melihat verifikasi.',
          title: 'Verifikasi Terkirim',
          typeMsg: DialogMessageType.success,
          canClose: false,
          iconSvgPath: Assets.dialogOtp,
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
          onConfirmed: () {
            Get.back();
          },
        ),
      );
    } catch (e, i) {
      if (GetKeys.checkError(e)) return;

      Logger().error({"error": e, "line": i, 'a': e.runtimeType, 'v': e is Map},
          title: 'forgot password submit');

      // dialog error
      DialogHelpers().run(
        DialogMessageModel(
          message: e is Map
              ? e['message'] ?? Message.warnGlobal()
              : Message.warnGlobal(),
          title: 'Email Tidak Ditemukan',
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

  void formNewPassword() {
    // DIALOG: VALID EMAIL -> OPEN OTP FORM
    DialogHelpers().run(
      DialogMessageModel(
        message: 'Kata Sandi Baru Berhasil',
        title: 'Kata sandi Anda telah berhasil diubah.',
        typeMsg: DialogMessageType.success,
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
        onConfirmed: () {
          Get.back();
        },
      ),
    );
  }
}

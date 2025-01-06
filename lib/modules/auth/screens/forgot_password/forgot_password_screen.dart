import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/constants/loading_keys.dart';
import 'package:simfonia_hcis/common/controllers/loading_controller.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_primary.dart';
import 'package:simfonia_hcis/common/widgets/forms/input_text.dart';
import 'package:simfonia_hcis/common/widgets/layouts/auth_scafold2.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/modules/auth/controllers/auth_controller.dart';
import 'package:simfonia_hcis/modules/auth/screens/forgot_password/forgot_password_controller.dart';
import 'package:simfonia_hcis/common/widgets/forms/combobox/input_combobox.dart';
import 'package:simfonia_hcis/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:simfonia_hcis/common/models/branch_model.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPasswordController());
    final loadingC = Get.find<LoadingController>();
    final authC = Get.find<AuthController>();

    return AuthScafold2(
        title: 'Lupa Kata Sandi',
        subtitle: 'Perbarui kata sandi dengan email yang valid',
        spaceLogoNContent: 60,
        child: Column(
          children: [
            // START: USERNAME
            InputText(
              autofocus: true,
              rules: const [
                InputTextRules.required,
                InputTextRules.email,
              ],
              prefixIcon: SvgPicture.asset(Assets.iconUser),
              prefixErrorIcon: SvgPicture.asset(Assets.iconUserError),
              name: ForgotPasswordController.kEmail,
              formHelpers: controller.forgotPasswordForm,
              controller: controller.forgotPasswordForm.getTextController(
                ForgotPasswordController.kEmail,
              ),
              hideCaptWhileError: true,
              label: 'Email',
              placeholder: 'Masukan Email',
              captText: 'Masukkan email Anda yang terdaftar',
            ),
            // END: USERNAME

            // START: INPUT COMBOBOX
            InputComboBox(
              label: 'Unit Kerja',
              placeholder: 'Pilih Unit Kerja',
              prefixIcon: SvgPicture.asset(
                Assets.iconBranch,
                height: 16,
                width: 16,
              ),
              prefixErrorIcon: SvgPicture.asset(
                Assets.iconBranchError,
                width: 16,
              ),
              hideSearchInput: true,
              rules: const [InputComboBoxRules.required],
              name: ForgotPasswordController.kBranch,
              formHelpers: controller.forgotPasswordForm,
              values: controller.forgotPasswordForm
                  .getComboBoxValues(ForgotPasswordController.kBranch),
              data: BranchModel.data,
              withoutEnterSpace: true,
              onFilter: (_, __) async {
                return ComboBoxModel.parseFromMap(
                  valueKey: 'kode',
                  labelKey: 'nama',
                  data: await authC.branchOpts(),
                );
              },
            ),
            // END: INPUT COMBOBOX

            const MSpacingGap(level: SpacingLevel.l2),
            const MSpacingGap(level: SpacingLevel.l2),

            Obx(
              () => ButtonPrimary(
                isLoading: loadingC.getVars(LoadingKeys.submit),
                width: double.infinity,
                textButton: 'Kirim',
                onPressed: controller.formSendEmailToCheck,
              ),
            ),
          ],
        ));
  }
}

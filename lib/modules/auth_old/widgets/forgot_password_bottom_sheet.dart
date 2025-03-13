import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/branch_model.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth_old/controllers/forgot_password_controller.dart';

class ForgotPasswordBottomSheet extends StatelessWidget {
  const ForgotPasswordBottomSheet({super.key, required this.loadOpts});

  final Future<List> Function() loadOpts;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPasswordController());
    final loadingC = Get.find<LoadingController>();

    return ButtomSheetCavas(
        title: 'Lupa Kata Sandi',
        height: 242,
        child: Column(
          children: [
            // START: USERNAME
            InputText(
              isSmall: true,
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
              isSmall: true,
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
                  data: await loadOpts(),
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
                level: ButtonLevel.md,
                textButton: 'Kirim',
                onPressed: controller.formSendEmailToCheck,
              ),
            ),
          ],
        ));
  }
}

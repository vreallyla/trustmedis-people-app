import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/branch_model.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_text.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth_old/controllers/auth_controller.dart';
import 'package:trustmedis_careezy/modules/auth_old/controllers/login_controller.dart';

class LoginBottomSheet extends StatelessWidget {
  const LoginBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final loadingC = Get.find<LoadingController>();
    final authC = Get.find<AuthController>();
    final controller = Get.put(LoginController());

    return ButtomSheetCavas(
        title: 'Masuk',
        height: 378,
        child: Column(
          children: [
            // START: USERNAME
            InputText(
              isSmall: true,
              rules: const [
                InputTextRules.required,
                InputTextRules.email,
              ],
              prefixIcon: SvgPicture.asset(Assets.iconUser),
              prefixErrorIcon: SvgPicture.asset(Assets.iconUserError),
              name: LoginController.vUsername,
              formHelpers: controller.formHelpers,
              controller: controller.formHelpers.getTextController(
                LoginController.vUsername,
              ),
              label: 'Email',
              placeholder: 'Masukan Email',
            ),
            // END: USERNAME

            // START: PASSWORD
            InputText(
              isSmall: true,
              prefixIcon: SvgPicture.asset(Assets.iconPassword),
              prefixErrorIcon: SvgPicture.asset(Assets.iconPasswordError),
              rules: const [
                InputTextRules.required,
              ],
              name: LoginController.vPassword,
              formHelpers: controller.formHelpers,
              controller: controller.formHelpers.getTextController(
                LoginController.vPassword,
              ),
              label: 'Kata Sandi',
              placeholder: 'Kata Sandi (8+ Karakter)',
              obscureText: true,
            ),
            // END: PASSWORD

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
              name: LoginController.kBranch,
              formHelpers: controller.formHelpers,
              values: controller.formHelpers
                  .getComboBoxValues(LoginController.kBranch),
              data: BranchModel.data,
              withoutEnterSpace: true,
              onFilter: (_, __) async {
                return ComboBoxModel.parseFromMap(
                    valueKey: 'kode',
                    labelKey: 'nama',
                    data: await controller.branchOpts());
              },
            ),
            // END: INPUT COMBOBOX

            const MSpacingGap(
              level: SpacingLevel.l4,
            ),

            Obx(
              () => ButtonPrimary(
                width: double.infinity,
                level: ButtonLevel.md,
                textLoading: 'Mengirim Data...',
                isLoading: loadingC.getVars(LoadingKeys.submit),
                textButton: 'Masuk',
                onPressed: controller.send,
              ),
            ),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),

            ButtonText(
              text: 'Lupa Kata Sandi?',
              onPressed: authC.showForgotPasswordBotomSheet,
            ),
          ],
        ));
  }
}

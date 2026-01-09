import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';

import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_text.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/auth_layout.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth/screens/login/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // background status bar
        statusBarIconBrightness: Brightness.dark, // Android: icon/jam hitam
        statusBarBrightness:
            Brightness.dark, // iOS: icon/jam gelap (lihat catatan)
      ),
      child: AuthLayout(
        title: 'Masuk',
        subtitle: 'Masuk ke akun untuk menikmati fitur Trustmedis',
        child: Column(
          children: [
            // START: USERNAME
            InputText(
              rules: const [
                InputTextRules.required,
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
            // InputComboBox(
            //   label: 'Unit Kerja',
            //   placeholder: 'Pilih Unit Kerja',
            //   prefixIcon: SvgPicture.asset(
            //     Assets.iconBranch,
            //     height: 16,
            //     width: 16,
            //   ),
            //   prefixErrorIcon: SvgPicture.asset(
            //     Assets.iconBranchError,
            //     width: 16,
            //   ),
            //   hideSearchInput: true,
            //   rules: const [InputComboBoxRules.required],
            //   name: LoginController.kBranch,
            //   formHelpers: controller.formHelpers,
            //   values: controller.formHelpers
            //       .getComboBoxValues(LoginController.kBranch),
            //   data: BranchModel.data,
            //   withoutEnterSpace: true,
            //   onFilter: (_, __) async {
            //     return ComboBoxModel.parseFromMap(
            //         valueKey: 'kode',
            //         labelKey: 'nama',
            //         data: await controller.branchOpts());
            //   },
            // ),
            // END: INPUT COMBOBOX

            const MSpacingGap(
              level: SpacingLevel.l4,
            ),

            Obx(
              () => ButtonPrimary(
                width: double.infinity,
                textLoading: 'Mengirim Data...',
                isLoading: controller.loading.value,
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
              onPressed: () => Get.toNamed(RouteKeys().authForgotPassword),
            ),
          ],
        ),
      ),
    );
  }
}

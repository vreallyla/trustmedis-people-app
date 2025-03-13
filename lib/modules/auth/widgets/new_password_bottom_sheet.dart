import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/auth/screens/forgot_password/forgot_password_controller.dart';

class NewPasswordBottomSheet extends StatelessWidget {
  const NewPasswordBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPasswordController());

    final String kNewPassword = ForgotPasswordController.kNewPassword;
    final String kReNewPassword = ForgotPasswordController.kReNewPassword;

    return ButtomSheetCavas(
      height: 235,
      title: 'Kata Sandi Baru',
      child: Column(
        children: [
          // START: PASSWORD
          InputText(
            isSmall: true,
            prefixIcon: SvgPicture.asset(Assets.iconPassword),
            rules: const [
              InputTextRules.required,
            ],
            name: kNewPassword,
            formHelpers: controller.newPasswordForm,
            controller: controller.newPasswordForm.getTextController(
              kNewPassword,
            ),
            label: 'Kata Sandi',
            placeholder: 'Kata sandi (8+ karakter)',
            obscureText: true,
          ),
          // END: PASSWORD

          // START: PASSWORD
          InputText(
            isSmall: true,
            prefixIcon: SvgPicture.asset(Assets.iconPassword),
            rules: const [
              InputTextRules.required,
            ],
            name: kReNewPassword,
            formHelpers: controller.newPasswordForm,
            controller: controller.newPasswordForm.getTextController(
              kReNewPassword,
            ),
            label: 'Konfirmasi Kata Sandi',
            placeholder: 'Konfirmasi kata sandi (8+ karakter)',
            obscureText: true,
          ),
          // END: PASSWORD

          // START: GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
          ),
          // END: GAP

          ButtonPrimary(
            width: double.infinity,
            level: ButtonLevel.md,
            textButton: 'Perbarui Kata Sandi',
            onPressed: controller.formNewPassword,
          ),
        ],
      ),
    );
  }
}

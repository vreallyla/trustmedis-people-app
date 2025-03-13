import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/auth_old/widgets/new_password_bottom_sheet.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class VerificationCodeBottomSheet extends StatelessWidget {
  const VerificationCodeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    // final loadingC = Get.find<LoadingController>();

    void resetPassword() {
      Get.back();
      Get.bottomSheet(const NewPasswordBottomSheet(), isScrollControlled: true);
    }

    return ButtomSheetCavas(
      title: 'Masukkan Kode OTP',
      height: 246, // 298
      child: Column(
        children: [
          OtpTextField(
            numberOfFields: 5,

            //set to true to show as box or false to show as dash
            showFieldAsBox: true,
            fieldWidth: 44,
            fieldHeight: 44,
            clearText: true,
            borderRadius: BorderRadius.circular(8),
            margin: const EdgeInsets.only(right: 16.0),
            contentPadding: const EdgeInsets.symmetric(horizontal: 6.0),
            focusedBorderColor: MColors.greenIHC.l6,
            borderColor: MColors.grey.l4,
            showCursor: false,
            autoFocus: true,
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),

            //runs when a code is typed in
            onCodeChanged: (String code) {
              //handle validation or checks here
            },
            //runs when every textfield is filled
            onSubmit: (String verificationCode) {}, // end onSubmit
          ),

          // START: GAP
          const MSpacingGap(
            level: SpacingLevel.l3,
          ),
          // END: GAP

          // START: COUNTDOWN
          const MText(
            level: MTextLevel.md,
            text: '00:30',
            color: Colors.black,
          ),
          // END: COUNTDOWN

          // // START: GAP
          // const MSpacingGap(
          //   level: SpacingLevel.l3,
          // ),
          // // END: GAP

          // BadgeBasic(
          //   width: 146,
          //   bgColor: MColors.red.l1,
          //   textColor: MColors.red.l6,
          //   text: 'OTP Tidak Valid',
          //   imgUrl: Assets.iconStatusTimes,
          // ),
          // START: GAP
          const MSpacingGap(
            level: SpacingLevel.l3,
          ),
          // END: GAP

          // START: RESEND CODE BUTTON
          ButtonBorder(
            onPressed: DialogHelpers().commingSoon,
            isDisabled: true,
            textButton: 'Kirim Ulang Kode',
            level: ButtonLevel.md,
          ),
          // END: RESEND CODE BUTTON

          // START: GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
          ),
          // END: GAP
          // START: GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
          ),
          // END: GAP

          // START: BUTTON VERIFY
          ButtonPrimary(
            width: double.infinity,
            level: ButtonLevel.md,
            textButton: 'Verifikasi',
            onPressed: resetPassword,
          ),
          // END: BUTTON VERIFY
        ],
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_basic.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/auth_layout.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/auth/controllers/auth_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final authC = Get.find<AuthController>();

  late Timer timer;
  late int countdown;

  String otpCode = '';

  bool loadResendBtn = false;
  bool loadSubmitBtn = false;
  bool otpInvalid = false;

  @override
  void initState() {
    countdownEvent();
    super.initState();
    authC.otpValue.value.text = '';
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  void countdownEvent() {
    // SET COUNTDOWN BASED DB CONFIG
    countdown = authC.otpDurationInMinutes.value * 60;

    const oneSec = Duration(seconds: 1);
    timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (countdown == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            countdown--;
          });
        }
      },
    );
  }

  Future<void> resendEvent() async {
    setState(() {
      loadResendBtn = true;
    });

    bool isSuccess = await authC.otpResend();

    setState(() {
      loadResendBtn = false;
    });

    if (!isSuccess) return;
    authC.isResetOtp.value = true;
    setState(() {
      otpInvalid = false;
    });

    timer.cancel();
    countdownEvent();
  }

  Future<void> submitEvent() async {
    setState(() {
      if (otpInvalid) otpInvalid = false;
      loadSubmitBtn = true;
    });

    bool isSuccess = await authC.otpSubmit(otpCode);

    setState(() {
      if (otpInvalid == isSuccess) otpInvalid = !isSuccess;
      loadSubmitBtn = false;
    });
  }

  bool isResendBtnDisabled() => countdown > 0;
  bool isSubmitBtnDisabled() => loadResendBtn;

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
        title: 'Kode OTP',
        subtitle: 'Masukkan Kode OTP untuk Verifikasi',
        child: Column(
          children: [
            // Obx(
            //   () => TextField(
            //       onChanged: (value) {
            //         authC.isOtpSubmitActive.value = value.length < 5;
            //       },
            //       onSubmitted: (_) => submitEvent(),
            //       autofocus: true,
            //       autocorrect: false,
            //       textAlign: TextAlign.center,
            //       controller: authC.otpValue.value,
            //       style: const TextStyle(
            //         // fontWeight: FontWeight.w600,
            //         fontSize: 16,
            //         height: 1.14,
            //       ),
            //       decoration: InputDecoration(
            //         hintText: 'Masukkan Kode OTP',
            //         enabledBorder: UnderlineInputBorder(
            //           borderSide: BorderSide(color: MColors.grey.l3),
            //         ),
            //       )),
            // ),
            Obx(
              () => OtpTextField(
                numberOfFields: 5,
                keyboardType: TextInputType.text,
                //set to true to show as box or false to show as dash
                showFieldAsBox: true,
                fieldWidth: 44,
                fieldHeight: 44,
                clearText: authC.isResetOtp.value,
                borderRadius: BorderRadius.circular(8),
                margin: const EdgeInsets.only(right: 16.0),
                contentPadding: const EdgeInsets.symmetric(horizontal: 6.0),
                focusedBorderColor:
                    otpInvalid ? MColors.red.l4 : MColors.secondary.l6,
                borderColor: otpInvalid ? MColors.red.l6 : MColors.grey.l4,
                enabledBorderColor:
                    otpInvalid ? MColors.red.l6 : MColors.grey.l4,
                showCursor: false,
                autoFocus: true,
                textStyle: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
                onCodeChanged: (value) {
                  if (value.isNotEmpty) {
                    authC.isResetOtp.value = false;
                    setState(() {
                      otpInvalid = false;
                    });
                  }
                  authC.isOtpSubmitActive.value = value.length == 5;
                },
                onSubmit: (value) => {
                  authC.otpValue.value.text = value,
                }, // end onSubmit
              ),
            ),

            // START: GAP
            if (otpInvalid)
              const MSpacingGap(
                level: SpacingLevel.l3,
              ),
            // END: GAP

            if (otpInvalid)
              BadgeBasic(
                width: 146,
                bgColor: MColors.red.l1,
                textColor: MColors.red.l6,
                text: 'OTP Tidak Valid',
                imgUrl: Assets.iconStatusTimes,
              ),

            // START: GAP
            const MSpacingGap(
              level: SpacingLevel.l3,
            ),
            // END: GAP

            // START: COUNTDOWN
            MText(
              level: MTextLevel.md,
              // text: '00:30',
              text: StringHelpers.secondToReadable(val: countdown),
              color: Colors.black,
            ),
            // END: COUNTDOWN

            const MSpacingGap(
              level: SpacingLevel.l3,
            ),

            // START: BUTTON VERIFY
            ButtonPrimary(
              isLoading: loadSubmitBtn,
              isDisabled:
                  isSubmitBtnDisabled() || authC.isOtpSubmitActive.value,
              width: double.infinity,
              textButton: 'Verifikasi',
              onPressed: submitEvent,
            ),
            // END: BUTTON VERIFY

            // START: GAP
            const MSpacingGap(
              level: SpacingLevel.l3,
            ),
            // END: GAP

            // START: RESEND CODE BUTTON
            ButtonBorder(
              onPressed: resendEvent,
              width: double.infinity,
              disabledMsg: 'harap tunggu waktu habis',
              isDisabled: isResendBtnDisabled(),
              textButton: 'Kirim Ulang Kode',
              isLoading: loadResendBtn,
            ),
            // END: RESEND CODE BUTTON

            MSpacingGap(level: SpacingLevel.l2),

            ButtonBorder(
              textButton: 'Kembali',
              isDisabled:
                  isSubmitBtnDisabled() || authC.isOtpSubmitActive.value,
              level: ButtonLevel.lg,
              onPressed: Get.back,
              width: double.infinity,
              prefixIcon: IconifyIcon(
                icon: 'basil:arrow-left-outline',
                color: MColors.dark.l8,
              ),
            ),

            // START: GAP
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),
            // END: GAP
          ],
        ));
  }
}

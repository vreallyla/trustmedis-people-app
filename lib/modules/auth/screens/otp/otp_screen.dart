import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/layouts/auth_scafold2.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/modules/auth/controllers/auth_controller.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';
import 'package:simfonia_hcis/common/utils/log.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/common/widgets/badge/badge_basic.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_border.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_primary.dart';
import 'package:simfonia_hcis/common/utils/string_helpers.dart';

import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';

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
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  void countdownEvent() {
    countdown = 30;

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
    return AuthScafold2(
        title: 'Kode OTP',
        subtitle: 'Masukkan Kode OTP untuk Verifikasi',
        spaceLogoNContent: 60,
        child: Column(
          children: [
            OtpTextField(
              numberOfFields: 5,
              keyboardType: TextInputType.text,
              //set to true to show as box or false to show as dash
              showFieldAsBox: true,
              fieldWidth: 44,
              fieldHeight: 44,
              clearText: true,
              borderRadius: BorderRadius.circular(8),
              margin: const EdgeInsets.only(right: 16.0),
              contentPadding: const EdgeInsets.symmetric(horizontal: 6.0),
              focusedBorderColor:
                  otpInvalid ? MColors.red.l4 : MColors.greenIHC.l6,
              borderColor: otpInvalid ? MColors.red.l6 : MColors.grey.l4,
              enabledBorderColor: otpInvalid ? MColors.red.l6 : MColors.grey.l4,
              showCursor: false,
              autoFocus: true,
              textStyle: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
              onSubmit: (String verificationCode) {
                Logger().info(verificationCode, title: 'submit otp');
                setState(() {
                  otpCode = verificationCode;
                });
              }, // end onSubmit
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

            // START: GAP
            const MSpacingGap(
              level: SpacingLevel.l3,
            ),
            // END: GAP

            // START: RESEND CODE BUTTON
            ButtonBorder(
              onPressed: resendEvent,
              width: 176,
              disabledMsg: 'harap tunggu waktu habis',
              isDisabled: isResendBtnDisabled(),
              textButton: 'Kirim Ulang Kode',
              level: ButtonLevel.md,
              isLoading: loadResendBtn,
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
              isLoading: loadSubmitBtn,
              isDisabled: isSubmitBtnDisabled(),
              width: double.infinity,
              textButton: 'Verifikasi',
              onPressed: submitEvent,
            ),
            // END: BUTTON VERIFY
          ],
        ));
  }
}

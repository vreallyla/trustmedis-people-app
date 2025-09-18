import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_basic.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ButtomSheetOtp extends StatefulWidget {
  const ButtomSheetOtp({
    super.key,
    this.timeResendActive = 30,
    required this.onResend,
    required this.onSubmit,
  });

  final int timeResendActive;
  final Future<bool> Function() onResend;
  final Future<bool> Function(String otp) onSubmit;

  @override
  State<ButtomSheetOtp> createState() => _ButtomSheetOtpState();
}

class _ButtomSheetOtpState extends State<ButtomSheetOtp> {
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
    countdown = widget.timeResendActive;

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

    bool isSuccess = await widget.onResend();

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

    bool isSuccess = await widget.onSubmit(otpCode);

    setState(() {
      if (otpInvalid == isSuccess) otpInvalid = !isSuccess;
      loadSubmitBtn = false;
    });
  }

  bool isResendBtnDisabled() => countdown > 0;
  bool isSubmitBtnDisabled() => loadResendBtn;

  @override
  Widget build(BuildContext context) {
    return ButtomSheetCavas(
      title: 'Masukkan Kode OTP',
      height: otpInvalid ? 298 : 246,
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
                otpInvalid ? MColors.red.l4 : MColors.secondary.l6,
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
            level: ButtonLevel.md,
            textButton: 'Verifikasi',
            onPressed: submitEvent,
          ),
          // END: BUTTON VERIFY
        ],
      ),
    );
  }
}

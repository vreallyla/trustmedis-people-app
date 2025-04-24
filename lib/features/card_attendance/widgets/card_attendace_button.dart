import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';

class CardAttendanceButton extends StatelessWidget {
  const CardAttendanceButton({
    super.key,
    required this.text,
    required this.borderColor,
    required this.textColor,
    required this.bgGradients,
  });

  final String text;
  final Color borderColor;
  final Color textColor;
  final List<Color> bgGradients;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<CardAttendanceController>();
    double diameter = 16;

    return InkWell(
      onTap: c.openConfirmAtteds,
      borderRadius: BorderRadius.circular(diameter),
      child: Container(
        padding: const EdgeInsets.all(16), // Space around the button
        decoration: BoxDecoration(
          color: borderColor, // Light green background (clickable area)
          borderRadius: BorderRadius.circular(
              diameter), // Rounded corners for outer background
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(
              vertical: 12, horizontal: 24), // Button padding
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: bgGradients,
            ), // Dark green button
            borderRadius:
                BorderRadius.circular(4), // Rounded corners for button
          ),
          child: Center(
            child: Obx(
              () => MText(
                text: c.alreadyCheckin.value ? 'Keluar' : 'Masuk',
                level: MTextLevel.md,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );

    // TODO: Make sure this old code not needed in the future by design, Then can be deleted after it.
    //   return InkWell(
    //     onTap: c.openConfirmAtteds,
    //     child: Container(
    //       width: diameter,
    //       height: diameter,
    //       decoration: BoxDecoration(
    //         border: Border.all(
    //           color: borderColor,
    //           width: 6,
    //         ),
    //         borderRadius: BorderRadius.circular(diameter),
    //         gradient: LinearGradient(
    //           begin: Alignment.centerLeft,
    //           end: Alignment.centerRight,
    //           colors: bgGradients,
    //         ),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         crossAxisAlignment: CrossAxisAlignment.center,
    //         children: [
    //           IconifyIcon(
    //             icon: 'tabler:fingerprint',
    //             size: 32,
    //             color: textColor,
    //           ),

    //           // GAP
    //           const SizedBox(
    //             height: 2,
    //           ),
    //           MText(
    //             text: text,
    //             isBold: true,
    //             level: MTextLevel.xs,
    //             color: textColor,
    //           )
    //         ],
    //       ),
    //     ),
    //   );
  }
}

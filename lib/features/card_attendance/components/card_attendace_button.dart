import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/features/card_attendance/card_attendance_controller.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:iconify_design/iconify_design.dart';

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
    double diameter = 80;

    return InkWell(
      onTap: c.openConfirmAtteds,
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          border: Border.all(
            color: borderColor,
            width: 6,
          ),
          borderRadius: BorderRadius.circular(diameter),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: bgGradients,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconifyIcon(
              icon: 'tabler:fingerprint',
              size: 32,
              color: textColor,
            ),

            // GAP
            const SizedBox(
              height: 2,
            ),
            MText(
              text: text,
              isBold: true,
              level: MTextLevel.xs,
              color: textColor,
            )
          ],
        ),
      ),
    );
  }
}

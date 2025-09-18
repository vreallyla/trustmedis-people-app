import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/features/card_attendance/widgets/card_attendace_time_card.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class CardAttendance extends StatelessWidget {
  const CardAttendance({super.key});

  @override
  Widget build(BuildContext context) {
    // final c = Get.find<CardAttendanceController>();

    // final loadingC = Get.find<LoadingController>();
    // final loadingKey = LoadingKeys.hAttends;
    // bool isLoading() => loadingC.getVars(loadingKey);

    // String textBtn() {
    //   if (isLoading()) return 'Memuat';
    //   return c.alreadyCheckin.value ? 'Keluar' : 'Masuk';
    // }

    // Color borderColor() {
    //   if (isLoading()) return MColors.grey.l1;

    //   return c.alreadyCheckin.value ? MColors.red.l3 : MColors.secondary.l4;
    // }

    // Color textColor() {
    //   if (isLoading()) return MColors.grey.l4;

    //   return c.alreadyCheckin.value ? MColors.red.l6 : MColors.secondary.l7;
    // }

    // List<Color> bgGradients() {
    //   if (isLoading()) return [MColors.grey.l2, MColors.grey.l2];

    //   return c.alreadyCheckin.value
    //       ? [MColors.red.l0, MColors.red.l2]
    //       : [MColors.secondary.l3, MColors.secondary.l2];
    // }

    return CardWithHead(
      title: 'Kehadiran',
      titleBgGradients: [MColors.primary.l5, MColors.primary.l8],
      child: const Row(
        children: [
          CardAttendaceTimeCard(),

          // GAP
          // MSpacingGap(
          //   level: SpacingLevel.l2,
          //   symmetric: MSpacingType.horizontal,
          // ),

          // Obx(
          //   () => CardAttendanceButton(
          //     bgGradients: bgGradients(),
          //     borderColor: borderColor(),
          //     text: textBtn(),
          //     textColor: textColor(),
          //   ),
          // ),
        ],
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/loading_keys.dart';
import 'package:simfonia_hcis/common/controllers/loading_controller.dart';
import 'package:simfonia_hcis/features/card_attendance/card_attendance_controller.dart';
import 'package:simfonia_hcis/features/card_attendance/components/card_attendace_button.dart';
import 'package:simfonia_hcis/features/card_attendance/components/card_attendace_time_card.dart';
import 'package:simfonia_hcis/common/widgets/cards/card_with_head.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';

import 'package:simfonia_hcis/styles/m_colors.dart';

class CardAttendance extends StatelessWidget {
  const CardAttendance({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<CardAttendanceController>();

    final loadingC = Get.find<LoadingController>();
    final loadingKey = LoadingKeys.hAttends;
    bool isLoading() => loadingC.getVars(loadingKey);

    String textBtn() {
      if (isLoading()) return 'Memuat';
      return c.alreadyCheckin.value ? 'Keluar' : 'Masuk';
    }

    Color borderColor() {
      if (isLoading()) return MColors.grey.l1;

      return c.alreadyCheckin.value ? MColors.red.l3 : MColors.greenIHC.l4;
    }

    Color textColor() {
      if (isLoading()) return MColors.grey.l4;

      return c.alreadyCheckin.value ? MColors.red.l6 : MColors.greenIHC.l7;
    }

    List<Color> bgGradients() {
      if (isLoading()) return [MColors.grey.l2, MColors.grey.l2];

      return c.alreadyCheckin.value
          ? [MColors.red.l0, MColors.red.l2]
          : [MColors.greenIHC.l3, MColors.greenIHC.l2];
    }

    return CardWithHead(
        title: 'Kehadiran',
        child: Row(
          children: [
            const CardAttendaceTimeCard(),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l2,
              symmetric: MSpacingType.horizontal,
            ),

            Obx(
              () => CardAttendanceButton(
                bgGradients: bgGradients(),
                borderColor: borderColor(),
                text: textBtn(),
                textColor: textColor(),
              ),
            ),
          ],
        ));
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/loading_keys.dart';
import 'package:simfonia_hcis/common/controllers/loading_controller.dart';
import 'package:simfonia_hcis/common/utils/datetime_helpers.dart';
import 'package:simfonia_hcis/features/card_attendance/card_attendance_controller.dart';
import 'package:simfonia_hcis/common/widgets/cards/card_plain.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text_heading.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_heading_model.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/typography_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CardAttendaceTimeCard extends StatelessWidget {
  const CardAttendaceTimeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<CardAttendanceController>();

    final loadingC = Get.find<LoadingController>();
    final loadingKey = LoadingKeys.hAttends;
    bool isLoading() => loadingC.getVars(loadingKey);

    return Expanded(
      child: CardPlain(
        paddingLevel: SpacingLevel.l1_5,
        bgColor: MColors.grey.l1,
        child: Column(
          children: [
            // TIME
            Obx(() => MTextHeading(
                  color: typographyDefaultColor,
                  level: MTextHeadingLevel.l4,
                  text: c.timeNow.value,
                )),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l0,
            ),

            // DATE
            Obx(() => MText(
                  color: typographyLightColor,
                  level: MTextLevel.xs,
                  isBold: true,
                  text: c.dateNow.value,
                )),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l1_5,
            ),

            // START TIME POST CARD ---------------------------------------------
            CardPlain(
              paddingLevel: SpacingLevel.l2_5,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // START JAM MASUK SECTION ---------------------------------------------
                    Column(
                      children: [
                        Container(
                          padding:
                              EdgeInsets.all(spacingList[SpacingLevel.l1]!),
                          decoration: BoxDecoration(
                            color: MColors.greenIHC.l6,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: IconifyIcon(
                            icon: 'tabler:clock-hour-8',
                            size: spacingList[SpacingLevel.l2]!,
                            color: Colors.white,
                          ),
                        ),

                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l1,
                        ),

                        // TEXT JAM MASUK
                        MText(
                          color: typographyLightMoreColor,
                          level: MTextLevel.xs,
                          isBold: true,
                          text: 'Jam Masuk',
                        ),

                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l1,
                        ),

                        // TEXT JAM MASUK VALUE
                        Obx(
                          () => Skeletonizer(
                            enabled: isLoading(),
                            child: MTextHeading(
                              color: MColors.dark.l6,
                              level: MTextHeadingLevel.l5,
                              text: c.checkInDate.value != null
                                  ? getCurrentTime(date: c.checkInDate.value!)
                                  : '--:--',
                            ),
                          ),
                        ),
                      ],
                    ),
                    // END JAM MASUK SECTION -----------------------------------------------

                    // GAP
                    const MSpacingGap(
                      level: SpacingLevel.l2,
                      symmetric: MSpacingType.horizontal,
                    ),

                    // START JAM KELUAR SECTION ---------------------------------------------
                    Column(
                      children: [
                        // ICON
                        Container(
                          padding:
                              EdgeInsets.all(spacingList[SpacingLevel.l1]!),
                          decoration: BoxDecoration(
                            color: MColors.red.l6,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: IconifyIcon(
                            icon: 'tabler:clock-hour-5',
                            size: spacingList[SpacingLevel.l2]!,
                            color: Colors.white,
                          ),
                        ),

                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l1,
                        ),

                        // TEXT JAM KELUAR
                        MText(
                          color: typographyLightMoreColor,
                          level: MTextLevel.xs,
                          isBold: true,
                          text: 'Jam Keluar',
                        ),

                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l1,
                        ),

                        // TEXT JAM MASUK VALUE
                        Obx(
                          () => Skeletonizer(
                            enabled: isLoading(),
                            child: MTextHeading(
                              color: MColors.dark.l6,
                              level: MTextHeadingLevel.l5,
                              text: c.checkOutDate.value != null
                                  ? getCurrentTime(date: c.checkOutDate.value!)
                                  : '--:--',
                            ),
                          ),
                        ),
                      ],
                    ),
                    // END JAM KELUAR SECTION -----------------------------------------------
                  ],
                ),
              ),
            )
            // END TIME POST CARD -----------------------------------------------
          ],
        ),
      ),
    );
  }
}

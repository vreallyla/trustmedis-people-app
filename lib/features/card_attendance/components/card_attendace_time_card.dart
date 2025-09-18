import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_heading.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_heading_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';
import 'package:trustmedis_careezy/features/card_attendance/components/card_attendace_button.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CardAttendaceTimeCard extends StatelessWidget {
  const CardAttendaceTimeCard({super.key});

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

      return c.alreadyCheckin.value ? MColors.red.l1 : MColors.secondary.l2;
    }

    Color textColor() {
      if (isLoading()) return MColors.grey.l4;

      return c.alreadyCheckin.value ? MColors.red.l6 : MColors.secondary.l7;
    }

    List<Color> bgGradients() {
      if (isLoading()) return [MColors.grey.l2, MColors.grey.l2];

      return c.alreadyCheckin.value
          ? [MColors.red.l6, MColors.red.l6]
          : [MColors.secondary.l6, MColors.secondary.l6];
    }

    return Expanded(
      child: Column(
        children: [
          // DATETIME START
          Obx(
            () => MTextHeading(
              text: c.timeNow.value,
              color: typographyDefaultColor,
              level: MTextHeadingLevel.l3,
            ),
          ),
          const MSpacingGap(
            level: SpacingLevel.l0,
          ),
          Obx(
            () => MText(
              text:
                  "${c.branch.length > 30 ? '${c.branch.substring(0, 30)}...' : c.branch} | ${c.dateNow.value}",
              color: typographyLightColor,
              level: MTextLevel.xs,
              isBold: true,
            ),
          ),
          // DATETIME END

          // BUTTON START
          const MSpacingGap(level: SpacingLevel.l2),
          Obx(
            () => CardAttendanceButton(
              bgGradients: bgGradients(),
              borderColor: borderColor(),
              text: textBtn(),
              textColor: textColor(),
            ),
          ),
          // BUTTON END

          // ATTENDANCE HOUR START
          const MSpacingGap(level: SpacingLevel.l4),
          CardPlain(
            paddingLevel: SpacingLevel.l1_5,
            bgColor: MColors.grey.l1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    MText(
                      text: 'Jam Masuk',
                      level: MTextLevel.xs,
                      isBold: true,
                      color: MColors.dark.l3,
                    ),
                    const MSpacingGap(
                      level: SpacingLevel.l1,
                    ),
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
                Column(
                  children: [
                    MText(
                      text: 'Jam Keluar',
                      level: MTextLevel.xs,
                      isBold: true,
                      color: MColors.dark.l3,
                    ),
                    const MSpacingGap(
                      level: SpacingLevel.l1,
                    ),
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
                )
              ],
            ),
          ),
          // ATTENDANCE HOUR END
        ],
      ),
    );

    // TODO: Make sure this old code not needed in the future by design, Then can be deleted after it.
    // return Expanded(
    //   child: CardPlain(
    //     paddingLevel: SpacingLevel.l1_5,
    //     bgColor: MColors.grey.l1,
    //     child: Column(
    //       children: [
    //         // TIME
    //         Obx(() => MTextHeading(
    //               color: typographyDefaultColor,
    //               level: MTextHeadingLevel.l4,
    //               text: c.timeNow.value,
    //             )),

    //         // GAP
    //         const MSpacingGap(
    //           level: SpacingLevel.l0,
    //         ),

    //         // DATE
    //         Obx(() => MText(
    //               color: typographyLightColor,
    //               level: MTextLevel.xs,
    //               isBold: true,
    //               text: c.dateNow.value,
    //             )),

    //         // GAP
    //         const MSpacingGap(
    //           level: SpacingLevel.l1_5,
    //         ),

    //         // START TIME POST CARD ---------------------------------------------
    //         CardPlain(
    //           paddingLevel: SpacingLevel.l2_5,
    //           child: SingleChildScrollView(
    //             scrollDirection: Axis.horizontal,
    //             child: Row(
    //               mainAxisAlignment: MainAxisAlignment.center,
    //               children: [
    //                 // START JAM MASUK SECTION ---------------------------------------------
    //                 Column(
    //                   children: [
    //                     Container(
    //                       padding:
    //                           EdgeInsets.all(spacingList[SpacingLevel.l1]!),
    //                       decoration: BoxDecoration(
    //                         color: MColors.secondary.l6,
    //                         borderRadius: BorderRadius.circular(100),
    //                       ),
    //                       child: IconifyIcon(
    //                         icon: 'tabler:clock-hour-8',
    //                         size: spacingList[SpacingLevel.l2]!,
    //                         color: Colors.white,
    //                       ),
    //                     ),

    //                     // GAP
    //                     const MSpacingGap(
    //                       level: SpacingLevel.l1,
    //                     ),

    //                     // TEXT JAM MASUK
    //                     MText(
    //                       color: typographyLightMoreColor,
    //                       level: MTextLevel.xs,
    //                       isBold: true,
    //                       text: 'Jam Masuk',
    //                     ),

    //                     // GAP
    //                     const MSpacingGap(
    //                       level: SpacingLevel.l1,
    //                     ),

    //                     // TEXT JAM MASUK VALUE
    //                     Obx(
    //                       () => Skeletonizer(
    //                         enabled: isLoading(),
    //                         child: MTextHeading(
    //                           color: MColors.dark.l6,
    //                           level: MTextHeadingLevel.l5,
    //                           text: c.checkInDate.value != null
    //                               ? getCurrentTime(date: c.checkInDate.value!)
    //                               : '--:--',
    //                         ),
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //                 // END JAM MASUK SECTION -----------------------------------------------

    //                 // GAP
    //                 const MSpacingGap(
    //                   level: SpacingLevel.l2,
    //                   symmetric: MSpacingType.horizontal,
    //                 ),

    //                 // START JAM KELUAR SECTION ---------------------------------------------
    //                 Column(
    //                   children: [
    //                     // ICON
    //                     Container(
    //                       padding:
    //                           EdgeInsets.all(spacingList[SpacingLevel.l1]!),
    //                       decoration: BoxDecoration(
    //                         color: MColors.red.l6,
    //                         borderRadius: BorderRadius.circular(100),
    //                       ),
    //                       child: IconifyIcon(
    //                         icon: 'tabler:clock-hour-5',
    //                         size: spacingList[SpacingLevel.l2]!,
    //                         color: Colors.white,
    //                       ),
    //                     ),

    //                     // GAP
    //                     const MSpacingGap(
    //                       level: SpacingLevel.l1,
    //                     ),

    //                     // TEXT JAM KELUAR
    //                     MText(
    //                       color: typographyLightMoreColor,
    //                       level: MTextLevel.xs,
    //                       isBold: true,
    //                       text: 'Jam Keluar',
    //                     ),

    //                     // GAP
    //                     const MSpacingGap(
    //                       level: SpacingLevel.l1,
    //                     ),

    //                     // TEXT JAM MASUK VALUE
    //                     Obx(
    //                       () => Skeletonizer(
    //                         enabled: isLoading(),
    //                         child: MTextHeading(
    //                           color: MColors.dark.l6,
    //                           level: MTextHeadingLevel.l5,
    //                           text: c.checkOutDate.value != null
    //                               ? getCurrentTime(date: c.checkOutDate.value!)
    //                               : '--:--',
    //                         ),
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //                 // END JAM KELUAR SECTION -----------------------------------------------
    //               ],
    //             ),
    //           ),
    //         )
    //         // END TIME POST CARD -----------------------------------------------
    //       ],
    //     ),
    //   ),
    // );
  }
}

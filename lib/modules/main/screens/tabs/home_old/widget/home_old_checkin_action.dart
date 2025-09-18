import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/home_old_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/widget/card_old_time.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeCheckinAction extends StatefulWidget {
  const HomeCheckinAction({super.key});

  @override
  State<HomeCheckinAction> createState() => _HomeCheckinActionState();
}

class _HomeCheckinActionState extends State<HomeCheckinAction> {
  @override
  Widget build(BuildContext context) {
    final homeC = Get.find<HomeController>();
    final loadingC = Get.find<LoadingController>();

    void checkInEvent() async {
      homeC.checkLocEvent();
    }

    return MSpacing(
      symmetric: MSpacingType.horizontal,
      level: SpacingLevel.l2,
      child: MSpacingSide(
        topLevel: SpacingLevel.l11,
        child: Obx(
          () => Skeletonizer(
            enabled: loadingC.getVars(homeC.lAttendsInfo),
            child: CardCanvas(
              height: 252,
              isTransparent: true,
              child: Column(
                children: [
                  Obx(
                    () => Row(
                      children: [
                        // START: CHECK IN INFO
                        Expanded(
                          child: CardTime(
                            imgUrl: Assets.iconClockIn,
                            title: 'Check In',
                            timeClock: homeC.checkInDate.value != null
                                ? DateFormat.Hm()
                                    .format(homeC.checkInDate.value!)
                                : '00:00',
                            bg: MColors.secondary.l1,
                            textColor: MColors.secondary.l7,
                          ),
                        ),
                        // END: CHECK IN INFO

                        // START: GAP
                        const MSpacingGap(
                          symmetric: MSpacingType.horizontal,
                          level: SpacingLevel.l2,
                        ),
                        // END: GAP

                        // START: CHECK OUT INFO
                        Expanded(
                          child: CardTime(
                            imgUrl: Assets.iconClockOut,
                            title: 'Check Out',
                            timeClock: homeC.checkOutDate.value != null
                                ? DateFormat.Hm()
                                    .format(homeC.checkOutDate.value!)
                                : '00:00',
                            bg: MColors.red.l0,
                            textColor: MColors.red.l6,
                          ),
                        ),
                        // END: CHECK OUT INFO
                      ],
                    ),
                  ),

                  // START: GAP
                  const MSpacingGap(
                    level: SpacingLevel.l2,
                  ),
                  // END: GAP

                  CardCanvas(
                    child: Column(
                      children: [
                        // START: TIME RUNNING INFO
                        MSpacing(
                          level: SpacingLevel.l1,
                          child: Obx(
                            () => MText(
                              text:
                                  '${DateFormat.yMMMEd().format(DateTime.now())} | ${homeC.timeRunner.value is String ? homeC.timeRunner.value : '00:00'} Hours ',
                              isBold: true,
                              level: MTextLevel.sm,
                            ),
                          ),
                        ),
                        // END: TIME RUNNING INFO

                        // START: GAP
                        const MSpacingGap(
                          level: SpacingLevel.l1,
                        ),
                        // END: GAP

                        // ATTENDANCE BUTTON
                        ButtonPrimary(
                          isDanger: homeC.alreadyCheckin.value,
                          textButton: homeC.alreadyCheckin.value
                              ? 'Check Out'
                              : 'Check In',
                          onPressed: checkInEvent,
                          width: double.infinity,
                          level: ButtonLevel.md,
                        ),
                        // ATTENDANCE BUTTON
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

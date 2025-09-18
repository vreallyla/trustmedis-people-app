import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_glass.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/home_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/widget/card_time.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeHeadCheckinAction extends StatefulWidget {
  const HomeHeadCheckinAction({super.key});

  @override
  State<HomeHeadCheckinAction> createState() => _HomeHeadCheckinActionState();
}

class _HomeHeadCheckinActionState extends State<HomeHeadCheckinAction> {
  @override
  void initState() {
    super.initState();
    initializeDateFormatting();
  }

  @override
  Widget build(BuildContext context) {
    final homeC = Get.find<HomeController>();
    final loadingC = Get.find<LoadingController>();

    void checkInEvent() async {
      homeC.checkLocEvent();
    }

    return Obx(
      () => Skeletonizer(
        enabled: loadingC.getVars(homeC.lAttendsInfo),
        child: CardGlass(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(spacingList[SpacingLevel.l2]!),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: MColors.primary.l3.withAlpha((.3 * 255).toInt()),
              borderRadius: BorderRadius.circular(24),
              border: Border(
                top: BorderSide(
                  width: 3,
                  color: Colors.white
                      .withAlpha((0.6000000238418579 * 255).toInt()),
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha((.3 * 255).toInt()),
                  blurRadius: 15,
                  offset: const Offset(0, 200),
                  spreadRadius: -5,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // START TIME INFO ---------------------------------------------
                Row(
                  children: [
                    // START: CHECK IN INFO
                    Expanded(
                      child: CardTime(
                        imgUrl: Assets.iconClockIn,
                        title: 'Jam Masuk',
                        timeClock: homeC.checkInDate.value != null
                            ? DateFormat.Hm().format(homeC.checkInDate.value!)
                            : '00:00',
                        bg: MColors.secondary.l2,
                        textColor: MColors.secondary.l7,
                      ),
                    ),
                    // END: CHECK IN INFO

                    // START GAP ---------------------------------------------
                    const MSpacingGap(
                      symmetric: MSpacingType.horizontal,
                      level: SpacingLevel.l1_5,
                    ),
                    // END GAP -----------------------------------------------

                    // START: CHECK OUT INFO
                    Expanded(
                      child: CardTime(
                        imgUrl: Assets.iconClockOut,
                        title: 'Jam Keluar',
                        timeClock: homeC.checkOutDate.value != null
                            ? DateFormat.Hm().format(homeC.checkOutDate.value!)
                            : '00:00',
                        bg: MColors.red.l1,
                        textColor: MColors.red.l6,
                      ),
                    ),
                    // END: CHECK OUT INFO
                  ],
                ), // END TIME INFO -----------------------------------------------

                // START GAP ---------------------------------------------
                const MSpacingGap(
                  level: SpacingLevel.l1_5,
                ),
                // END GAP -----------------------------------------------

                CardCanvas(
                  child: Column(
                    children: [
                      // START: TIME RUNNING INFO
                      Obx(
                        () => MText(
                          text:
                              '${DateFormat("EEEE, d MMMM yyyy", "id_ID").format(DateTime.now())} | ${homeC.timeRunner.value is String ? homeC.timeRunner.value : '00:00'} Jam',
                          isBold: true,
                          level: MTextLevel.sm,
                          color: MColors.dark.l5,
                        ),
                      ),
                      // END: TIME RUNNING INFO

                      // START: GAP
                      const MSpacingGap(
                        level: SpacingLevel.l1_5,
                      ),
                      // END: GAP

                      // ATTENDANCE BUTTON
                      ButtonPrimary(
                        isDanger: homeC.alreadyCheckin.value,
                        textButton: homeC.alreadyCheckin.value
                            ? 'Jam Keluar'
                            : 'Jam Masuk',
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
    );
  }
}

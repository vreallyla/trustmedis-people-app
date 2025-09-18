import 'dart:async';

import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_heading.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_heading_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CardAttendance extends StatelessWidget {
  const CardAttendance({
    super.key,
    this.title = 'Kehadiran',
    this.checkInTime,
    this.checkOutTime,
    this.isLoading = false,
    this.isDisabled = false,
    this.onTap,
  });

  final String? title;
  final String? checkInTime;
  final String? checkOutTime;
  final bool? isLoading;
  final bool? isDisabled;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    double diameter = 80;

    final String startTime = checkInTime is String
        ? checkInTime!.split(":").sublist(0, 2).join(':')
        : '--:--';
    final String endTime = checkOutTime is String
        ? checkOutTime!.split(":").sublist(0, 2).join(':')
        : '--:--';

    String textBtn() {
      if (isDisabled!) return 'Masuk';
      if (isLoading!) return 'Memuat';
      return checkInTime is String ? 'Keluar' : 'Masuk';
    }

    Color borderColor() {
      if (isLoading! || isDisabled!) return MColors.grey.l1;

      return checkInTime is String ? MColors.red.l3 : MColors.secondary.l4;
    }

    Color textColor() {
      if (isLoading! || isDisabled!) return MColors.grey.l4;

      return checkInTime is String ? MColors.red.l6 : MColors.secondary.l7;
    }

    List<Color> bgGradients() {
      if (isLoading! || isDisabled!) return [MColors.grey.l2, MColors.grey.l2];

      return checkInTime is String
          ? [MColors.red.l0, MColors.red.l2]
          : [MColors.secondary.l3, MColors.secondary.l2];
    }

    void runTap() {
      if (isDisabled == true || isLoading == true) return;

      if (onTap != null) onTap!();
    }

    return CardWithHead(
      title: title!,
      child: Row(
        children: [
          Expanded(
            child: CardPlain(
              paddingLevel: SpacingLevel.l1_5,
              bgColor: MColors.grey.l1,
              child: Column(
                children: [
                  const CardAttendanceTimeRunner(),

                  // GAP
                  const MSpacingGap(
                    level: SpacingLevel.l1_5,
                  ),

                  // START TIME POST CARD ---------------------------------------------
                  CardPlain(
                    paddingLevel: SpacingLevel.l2_5,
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
                                color: MColors.secondary.l6,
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
                            Skeletonizer(
                              enabled: isLoading!,
                              child: MTextHeading(
                                color: MColors.dark.l6,
                                level: MTextHeadingLevel.l5,
                                text: startTime,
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
                            Skeletonizer(
                              enabled: isLoading!,
                              child: MTextHeading(
                                color: MColors.dark.l6,
                                level: MTextHeadingLevel.l5,
                                text: endTime,
                              ),
                            ),
                          ],
                        ),
                        // END JAM KELUAR SECTION -----------------------------------------------
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
            symmetric: MSpacingType.horizontal,
          ),

          InkWell(
            onTap: runTap,
            child: Container(
              width: diameter,
              height: diameter,
              decoration: BoxDecoration(
                border: Border.all(
                  color: borderColor(),
                  width: 6,
                ),
                borderRadius: BorderRadius.circular(diameter),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: bgGradients(),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconifyIcon(
                    icon: 'tabler:fingerprint',
                    size: 32,
                    color: textColor(),
                  ),

                  // GAP
                  const SizedBox(
                    height: 2,
                  ),
                  MText(
                    text: textBtn(),
                    isBold: true,
                    level: MTextLevel.xs,
                    color: textColor(),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CardAttendanceTimeRunner extends StatefulWidget {
  const CardAttendanceTimeRunner({super.key});

  @override
  State<CardAttendanceTimeRunner> createState() =>
      _CardAttendanceTimeRunnerState();
}

class _CardAttendanceTimeRunnerState extends State<CardAttendanceTimeRunner> {
  // Timer for interval date & time
  Timer? dateInterval;

  String dateNow = getCurrentDate();
  String timeNow = getCurrentTime();

  void intervalTime() async {
    final DateTime parsedDate = parseTz();
    final currentDate = getCurrentDate(date: parsedDate);
    final currentTime = getCurrentTime(date: parsedDate);

    setState(() {
      if (dateNow != currentDate) dateNow = currentDate;
      if (timeNow != currentTime) timeNow = currentTime;
    });
  }

  @override
  void initState() {
    super.initState();
    dateInterval = Timer.periodic(
      const Duration(seconds: 1),
      (_) => intervalTime(),
    );
  }

  @override
  void dispose() {
    if (dateInterval != null) dateInterval!.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // TIME
        MTextHeading(
          color: typographyDefaultColor,
          level: MTextHeadingLevel.l4,
          text: timeNow,
        ),

        // GAP
        const MSpacingGap(
          level: SpacingLevel.l0,
        ),

        // DATE
        MText(
          color: typographyLightColor,
          level: MTextLevel.xs,
          isBold: true,
          text: dateNow,
        ),
      ],
    );
  }
}

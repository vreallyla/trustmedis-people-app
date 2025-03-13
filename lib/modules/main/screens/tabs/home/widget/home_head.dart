import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/widget/home_announce_card.dart';

class HomeHead extends StatelessWidget {
  const HomeHead({super.key, required this.focusNode});

  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<HomeController>();

    return SizedBox(
      width: double.infinity,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // SPLASH COLORS
          // Image.asset(Assets.splashColors),

          // LOGO & ANNOUNCE
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // GAP
              const MSpacingGap(
                level: SpacingLevel.l12,
              ),

              // LOGO
              // SvgPicture.asset(Assets.careezyWhite),

              // GAP
              if (c.carouselData.isNotEmpty)
                const MSpacingGap(
                  level: SpacingLevel.l2,
                ),

              // ANNOUNCE
              if (c.carouselData.isNotEmpty) const HomeAnnounceCard(),

              // // GAP
              if (c.carouselData.isNotEmpty)
                const MSpacingGap(
                  level: SpacingLevel.l2,
                ),

              // const HomeNotifBadge(),
              // GAP
              const MSpacingGap(
                level: SpacingLevel.l10,
              ),

              Focus(focusNode: focusNode, child: const CardAttendance()),
            ],
          )
        ],
      ),
    );
  }
}

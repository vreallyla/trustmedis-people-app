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
          // LOGO & ANNOUNCE
          Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // GAP
                const MSpacingGap(
                  level: SpacingLevel.l12,
                ),

                // ANNOUNCE
                if (c.announcements.isNotEmpty || c.carouselLoading.value)
                  const HomeAnnounceCard(),

                // GAP
                if (c.announcements.isNotEmpty || c.carouselLoading.value)
                  const MSpacingGap(
                    level: SpacingLevel.l2,
                  ),

                Focus(focusNode: focusNode, child: const CardAttendance()),
              ],
            ),
          )
        ],
      ),
    );
  }
}

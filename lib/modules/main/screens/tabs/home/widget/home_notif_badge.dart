import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeNotifBadge extends StatelessWidget {
  const HomeNotifBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<HomeController>();

    return Obx(
      () => Skeletonizer(
        enabled: c.notificationCoutLoading.value,
        child: Skeleton.replace(
          replace: true,
          replacement: Container(
            padding: EdgeInsets.all(spacingList[SpacingLevel.l1]!),
            decoration: BoxDecoration(
              color: MColors.grey.l0,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(width: 2, color: MColors.grey.l3),
            ),
            child: Row(
              children: [
                Bone.circle(
                  size: spacingList[SpacingLevel.l4]!,
                ),
                const MSpacingGap(
                  level: SpacingLevel.l2,
                  symmetric: MSpacingType.horizontal,
                ),
                const Expanded(
                  child: Bone.text(
                    words: 3,
                  ),
                ),
                IconifyIcon(
                  icon: "tabler:chevron-right",
                  size: 22,
                  color: MColors.grey.l6,
                ),
                const MSpacingGap(
                  level: SpacingLevel.l0_5,
                  symmetric: MSpacingType.horizontal,
                ),
              ],
            ),
          ),
          child: InkWell(
            onTap: () => Get.toNamed(RouteKeys().notifications),
            child: Container(
              padding: EdgeInsets.all(spacingList[SpacingLevel.l1]!),
              decoration: BoxDecoration(
                color: MColors.secondary.l1,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(width: 2, color: MColors.secondary.l6),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(spacingList[SpacingLevel.l1]!),
                    decoration: BoxDecoration(
                      color: MColors.secondary.l9,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const IconifyIcon(
                      icon: "tabler:bell-ringing",
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                  const MSpacingGap(
                    level: SpacingLevel.l2,
                    symmetric: MSpacingType.horizontal,
                  ),
                  Expanded(
                    child: MText(
                      text:
                          'Anda memiliki ${c.notificationCount.value} notifikasi hari ini',
                      color: MColors.secondary.l9,
                      level: MTextLevel.sm,
                      isElipsis: true,
                    ),
                  ),
                  IconifyIcon(
                    icon: "tabler:chevron-right",
                    size: 22,
                    color: MColors.secondary.l9,
                  ),
                  const MSpacingGap(
                    level: SpacingLevel.l0_5,
                    symmetric: MSpacingType.horizontal,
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

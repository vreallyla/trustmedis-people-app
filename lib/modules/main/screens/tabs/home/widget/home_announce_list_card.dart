import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_row_card.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/models/button_row_card_model.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:iconify_design/iconify_design.dart';

class HomeAnnounceListCard extends StatelessWidget {
  const HomeAnnounceListCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<HomeController>();

    return Obx(
      () => AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        height: c.isOpenAnnouncement.value ? 324.0 : 0.0,
        child: ClipRect(
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: c.isOpenAnnouncement.value ? 1.0 : 0.0,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MText(
                        text: 'Pengumuman',
                        level: MTextLevel.sm,
                        color: typographyDefaultColor,
                        isBold: true,
                      ),
                      ButtonBorder(
                        textButton: 'Liat Semua',
                        onPressed: null,
                        level: ButtonLevel.sm,
                        suffixIcon: IconifyIcon(
                          icon: 'ph:arrow-right-bold',
                          size: spacingList[SpacingLevel.l2]!,
                          color: MColors.dark.l6,
                        ),
                      )
                    ],
                  ),

                  // GAP
                  const MSpacingGap(
                    level: SpacingLevel.l2,
                  ),
                  // START LIST CARD ---------------------------------------------
                  CardPlain(
                    paddingLevel: SpacingLevel.zero,
                    bgColor: MColors.grey.l0,
                    child: Column(
                      children: [
                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l1,
                        ),

                        ...[1, 2, 3, 4].map(
                          (e) => ButtonRowCard(
                            data: ButtonRowCardModel(
                              title: 'Town Hall Meeting',
                              subtitle: 'Kamis, 12 Agustus 2021',
                              imageLocal: Assets.mockupAva,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // END LIST CARD -----------------------------------------------

                  // GAP
                  const MSpacingGap(
                    level: SpacingLevel.l2,
                  ),

                  // GestureDetector to handle tap events
                  GestureDetector(
                    onTap: () => c.isOpenAnnouncement.value = false,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Announcement text
                        MText(
                          text: 'Tutup',
                          level: MTextLevel.xs,
                          color: typographyDefaultColor,
                          isBold: true,
                        ),

                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l1,
                          symmetric: MSpacingType.horizontal,
                        ),

                        // RotationTransition for the icon
                        IconifyIcon(
                          icon: 'tabler:chevron-up',
                          size: spacingList[SpacingLevel.l2_5]!,
                          color: typographyDefaultColor,
                        ),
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

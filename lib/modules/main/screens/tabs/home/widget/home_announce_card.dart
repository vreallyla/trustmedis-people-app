import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/widget/home_announce_list_card.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/widget/home_announce_top_card.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeAnnounceCard extends StatelessWidget {
  const HomeAnnounceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<HomeController>();

    List<Widget> dots() {
      return [1, 2, 3]
          .mapIndexed((i, _) => Obx(
                () => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: i == c.carouselIndex.value
                          ? MColors.primary.l6
                          : MColors.primary.l2,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                  ),
                ),
              ))
          .toList();
    }

    return CardPlain(
        paddingLevel: SpacingLevel.zero,
        withShadow: true,
        child: Column(
          children: [
            // GAP
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),

            // ANNOUNCE TOP CARD
            Obx(
              () => Skeletonizer(
                enabled: c.carouselLoading.value,
                child: const HomeAnnounceTopCard(),
              ),
            ),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),

            // ANNOUNCE LIST CARD
            const HomeAnnounceListCard(),

            Obx(
              () => Skeletonizer(
                enabled: c.carouselLoading.value,
                child: Skeleton.replace(
                  replace: true,
                  replacement: const Bone.text(
                    words: 1,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: dots(),
                  ),
                ),
              ),
            ),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),
          ],
        ));
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/announce_details/announce_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:trustmedis_careezy/common/widgets/badge/badge_small.dart';

import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

class HomeAnnounceCard extends StatelessWidget {
  const HomeAnnounceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<HomeController>();

    List<Widget> dots() {
      return List.generate(
          c.announcements.length,
          (int i) => Obx(
                () => Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: i == c.carouselIndex.value
                          ? MColors.primary.l6
                          : MColors.grey.l3,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                  ),
                ),
              ));
    }

    Widget buildCard(int index) {
      return Obx(() {
        final data = c.carouselLoading.value
            ? {}
            : c.announcements[index]['mNotif'] ?? {};
        final author = data['authorEmployee'] ?? {};
        return Column(
          children: [
            // START: MESSAGE CARD ---------------------------------------------
            CardPlain(
              bgColor: MColors.grey.l0,
              child: Column(
                children: [
                  InkWell(
                    onTap: () => Get.toNamed(
                      RouteKeys().announceDetails.replaceFirst(
                            ':id',
                            (c.announcements[index]['id'] ?? '').toString(),
                          ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Skeleton.replace(
                              replace: c.carouselLoading.value,
                              replacement: Bone.circle(
                                size: 32,
                              ),
                              child: (author?['filePhoto']?['pathUrl']) != null
                                  ? ImageNetwork(
                                      imageUrl: author['filePhoto']['pathUrl'],
                                      isRounded: true,
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(64),
                                      child: Image.asset(
                                        Assets.userPlaceHolder,
                                        height: 32,
                                        width: 32,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                            ),
                            MSpacingGap(
                              level: SpacingLevel.l1_5,
                              symmetric: MSpacingType.horizontal,
                            ),
                            Expanded(
                                child: Skeleton.replace(
                              replace: c.carouselLoading.value,
                              replacement: Bone.multiText(
                                width: 120,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MText(
                                    text:
                                        '${author['pegawaiNama'] ?? 'Nama kosong'} Memposting Pengumuman',
                                    level: MTextLevel.xxs,
                                    isBold: true,
                                    isElipsis: true,
                                  ),
                                  MSpacingGap(
                                    level: SpacingLevel.l0_5,
                                  ),
                                  MText(
                                    text: data['date'] != null
                                        ? getCurrentDateWithTime(
                                            date: DateTime.parse(data['date'])
                                                .toLocal())
                                        : 'Tanggal tidak tersedia',
                                    level: MTextLevel.xxs,
                                    color: MColors.dark.l3,
                                    isElipsis: true,
                                  ),
                                ],
                              ),
                            ))
                          ],
                        ),
                        // GAP
                        const MSpacingGap(
                          level: SpacingLevel.l2,
                        ),

                        // MESSAGE
                        CardPlain(
                          paddingLevel: SpacingLevel.l1_5,
                          roundLevel: SpacingLevel.l1,
                          borderColor: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Skeleton.replace(
                                    replace: c.carouselLoading.value,
                                    replacement: Bone.button(
                                      width: 60,
                                      height: 20,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: BadgeSmall(
                                      text: StringHelpers.toUcwords(
                                          data['priority'] ?? 'Unknown'),
                                      bgColor: AnnounceDetailVars.labelBgColors[
                                              (data['priority'] ?? '')
                                                  .toUpperCase()] ??
                                          MColors.grey.l0,
                                      textColor:
                                          AnnounceDetailVars.labelTextColors[
                                                  (data['priority'] ?? '')
                                                      .toUpperCase()] ??
                                              MColors.grey.l6,
                                    ),
                                  ),
                                  MSpacingGap(
                                    level: SpacingLevel.l1,
                                    symmetric: MSpacingType.horizontal,
                                  ),
                                  Expanded(
                                    child: Skeleton.replace(
                                      replace: c.carouselLoading.value,
                                      replacement: Bone.text(
                                        width: 162,
                                      ),
                                      child: MText(
                                        text:
                                            data['title'] ?? 'Judul Tidak Ada',
                                        level: MTextLevel.xs,
                                        isBold: true,
                                        isElipsis: true,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              MSpacingGap(
                                level: SpacingLevel.l1_5,
                              ),
                              Skeleton.replace(
                                replace: c.carouselLoading.value,
                                replacement: Bone.multiText(
                                  width: double.infinity,
                                  lines: 1,
                                ),
                                child: MText(
                                  text: (data['message'] ??
                                          'Tidak ada pesan tersedia')
                                      .replaceAll(r'\n\n', '\n')
                                      .replaceAll(r'\n', '\n'),
                                  maxLines: 2,
                                  isElipsis: true,
                                  level: MTextLevel.xs,
                                  align: TextAlign.left,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // END: MESSAGE CARD ---------------------------------------------
          ],
        );
      });
    }

    return CardPlain(
        paddingLevel: SpacingLevel.zero,
        withShadow: true,
        child: MSpacing(
          level: SpacingLevel.l2,
          symmetric: MSpacingType.vertical,
          child: Column(
            children: [
              // START: HEAD CARD
              Obx(
                () => Skeletonizer(
                  enabled: c.carouselLoading.value,
                  child: MSpacing(
                    level: SpacingLevel.l2,
                    symmetric: MSpacingType.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Skeleton.keep(
                          child: Text(
                            'Pengumuman',
                            style: Get.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: c.carouselLoading.value
                                  ? [
                                      Bone.text(
                                        width: 90,
                                      )
                                    ]
                                  : (c.announcements.length <= 1 ? [] : dots()),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ), // END: HEAD CARD

              // GAP
              const MSpacingGap(
                level: SpacingLevel.l2,
              ),

              // ANNOUNCE TOP CARD
              Obx(() {
                List<Widget> cardList =
                    (c.carouselLoading.value ? [{}] : c.announcements)
                        .mapIndexed((index, _) => buildCard(index))
                        .toList();

                return Skeletonizer(
                  enabled: c.carouselLoading.value,
                  child: SizedBox(
                    height: 192,
                    child: PageView.builder(
                      controller: PageController(
                        viewportFraction: .85,
                      ),
                      onPageChanged: (index) {
                        c.carouselIndex.value = index;
                      },
                      itemCount: cardList.length,
                      itemBuilder: (context, index) {
                        return Transform.scale(
                          scale: 1.08,
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: index == 0 ? 0 : 18,
                              right: index == cardList.length - 1 ? 0 : 18,
                              top: 4,
                            ),
                            child: cardList[index],
                          ),
                        );
                      },
                    ),
                  ),
                );
              }),
            ],
          ),
        ));
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_small.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/announce_details/announce_detail_controller.dart';
import 'package:trustmedis_careezy/modules/announce_details/announce_detail_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class AnnounceDetailScreen extends StatelessWidget {
  const AnnounceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(AnnounceDetailController());

    return ScaffoldTransaction(
      withScroll: true,
      title: AnnounceDetailVars.title,
      onRefresh: () async {
        await c.fetchDetails();
      },
      child: Obx(() {
        final author = c.data['authorEmployee'] ?? {};
        final file = c.data['files'] ?? {};
        return Skeletonizer(
          enabled: c.loading.value,
          child: Column(
            children: [
              CardPlain(
                child: Row(
                  children: [
                    Skeleton.replace(
                      replace: c.loading.value,
                      replacement: Bone.circle(
                        size: 32,
                      ),
                      child: (author?['filePhoto']?['pathUrl']) != null
                          ? ImageNetwork(
                              imageUrl: (author?['filePhoto']?['pathUrl']),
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
                      replace: c.loading.value,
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
                            text: c.data['date'] != null
                                ? getCurrentDateWithTime(
                                    date: DateTime.parse(c.data['date'])
                                        .toLocal(),
                                  )
                                : 'Waktu tidak diketahui',
                            level: MTextLevel.xxs,
                            color: MColors.dark.l3,
                            isElipsis: true,
                          ),
                        ],
                      ),
                    ))
                  ],
                ),
              ),
              // GAP
              const MSpacingGap(
                level: SpacingLevel.l2,
              ),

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
                          replace: c.loading.value,
                          replacement: Bone.button(
                            width: 60,
                            height: 20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: BadgeSmall(
                            text: StringHelpers.toUcwords(
                                (c.data['priority'] ?? 'Unknown')),
                            bgColor: AnnounceDetailVars.labelBgColors[
                                    (c.data['priority'] ?? 'Unknown')
                                        .toUpperCase()] ??
                                MColors.grey.l0,
                            textColor: AnnounceDetailVars.labelTextColors[
                                    (c.data['priority'] ?? 'Unknown')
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
                            replace: c.loading.value,
                            replacement: Bone.text(
                              width: 162,
                            ),
                            child: MText(
                              text: c.data['title'] ?? 'Judul tidak tersedia',
                              level: MTextLevel.xs,
                              isBold: true,
                              isElipsis: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    MSpacingGap(
                      level: SpacingLevel.l2,
                    ),
                    Skeleton.replace(
                      replace: c.loading.value,
                      replacement: Column(
                        children: [
                          Bone.multiText(
                            width: Get.width - 48,
                            lines: 3,
                          ),
                          MSpacingGap(),
                          Bone.multiText(
                            width: Get.width - 48,
                            lines: 4,
                          ),
                          MSpacingGap(),
                          Bone.multiText(
                            width: Get.width - 48,
                            lines: 2,
                          ),
                        ],
                      ),
                      child: MText(
                        text: (c.data['message'] ?? 'Pesan tidak tersedia')
                            .replaceAll(r'\n',
                                '\n'), // Ensure newline characters are rendered correctly
                        level: MTextLevel.xs,
                      ),
                    ),
                    MSpacingGap(
                      level: SpacingLevel.l2,
                    ),

                    // START" PDF CONTENT
                    if (file.keys.isNotEmpty)
                      Skeleton.replace(
                        replace: c.loading.value,
                        replacement: Bone.button(
                          width: 172,
                          height: 40,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: GestureDetector(
                          onTap: () {
                            Get.toNamed(RouteKeys().pdfPreview, arguments: {
                              'title': c.data['title'] ?? 'Dokumen Pengumuman',
                              'previewUrl': file['pathUrl'] ?? '',
                              'downloadUrl': file['pathUrl'] ?? '',
                            });
                          },
                          child: Container(
                              padding: const EdgeInsets.only(
                                top: 8,
                                bottom: 8,
                                left: 8,
                                right: 16,
                              ),
                              decoration: BoxDecoration(
                                color: MColors.grey.l1,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: MColors.red.l8,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: IconifyIcon(
                                      icon: 'cib:adobe-acrobat-reader',
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                  ),
                                  MSpacingGap(
                                    level: SpacingLevel.l1,
                                    symmetric: MSpacingType.horizontal,
                                  ),
                                  Expanded(
                                    child: MText(
                                      text:
                                          '${file['originalName'] ?? 'no_name'}${file['originalName'] is String && file['originalName'].toString().toLowerCase().contains('.pdf') ? '' : '.pdf'}',
                                      level: MTextLevel.xxs,
                                      isBold: true,
                                      isElipsis: true,
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              )),
                        ),
                      )
                    // END: PDF CONTENT
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

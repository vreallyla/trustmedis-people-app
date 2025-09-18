import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_round_with_opts.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_row_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CardTransRow extends StatelessWidget {
  const CardTransRow({
    super.key,
    this.onTap,
    required this.title,
    this.subtitle1,
    this.subtitle1Iconify = 'tabler:calendar-event',
    this.subtitle2,
    this.subtitle2Iconify = 'tabler:clock-hour-8',
    this.iconifyLeft,
    this.iconifyLeftColor,
    this.iconifyLeftBgColor,
    this.statusOpts = const [],
    this.statusValue,
  });

  final void Function()? onTap;
  final String title;
  final String? subtitle1;
  final String? subtitle1Iconify;
  final String? subtitle2;
  final String? subtitle2Iconify;
  final String? iconifyLeft;
  final Color? iconifyLeftColor;
  final Color? iconifyLeftBgColor;
  final List<CardTransRowStatus>? statusOpts;
  final String? statusValue;

  @override
  Widget build(BuildContext context) {
    final bool isImg = ['.jpg', '.jpeg', '.png', '.gif', 'webp']
        .any((e) => iconifyLeft?.toLowerCase().contains(e) == true);

    final bool isSvg =
        ['.svg'].any((e) => iconifyLeft?.toLowerCase().contains(e) == true);

    void handleOnTap() {
      if (onTap != null) return onTap!();

      ErrorHelpers().toComingSoon();
    }

    return MSpacingSide(
      topLevel: SpacingLevel.l1,
      child: InkWell(
        onTap: handleOnTap,
        child: Container(
          padding: EdgeInsets.all(spacingList[SpacingLevel.l2]!),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(
              Radius.circular(spacingList[SpacingLevel.l2]!),
            ),
          ),
          child: Skeleton.replace(
            replacement: const SkeletonLoading(),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ICON
                      if (iconifyLeft != null)
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: iconifyLeftBgColor ?? MColors.primary.l0,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(40),
                            ),
                          ),
                          child: Center(
                            child: isSvg
                                ? SvgPicture.asset(
                                    iconifyLeft!,
                                    width: 16,
                                  )
                                : isImg
                                    ? Image.asset(
                                        iconifyLeft!,
                                        width: 16,
                                      )
                                    : IconifyIcon(
                                        icon: iconifyLeft!,
                                        color: iconifyLeftColor ??
                                            MColors.primary.l6,
                                        size: 16,
                                      ),
                          ),
                        ),

                      //  GAP
                      if (iconifyLeft != null)
                        const MSpacingGap(
                          level: SpacingLevel.l1_5,
                          symmetric: MSpacingType.horizontal,
                        ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MText(
                              text: title,
                              level: MTextLevel.xs,
                              color: typographyMiddleColor,
                              isBold: true,
                              isElipsis: true,
                            ),

                            //  GAP
                            const MSpacingGap(
                              level: SpacingLevel.l0,
                            ),

                            if (subtitle1 != null)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  IconifyIcon(
                                    icon: subtitle1Iconify ??
                                        'tabler:calendar-event',
                                    size: 12,
                                    color: typographyLightColor,
                                  ),

                                  //  GAP
                                  const MSpacingGap(
                                    level: SpacingLevel.l0,
                                    symmetric: MSpacingType.horizontal,
                                  ),

                                  Expanded(
                                    child: MText(
                                      text: subtitle1!,
                                      level: MTextLevel.xs,
                                      color: typographyLightColor,
                                      isElipsis: true,
                                    ),
                                  ),
                                ],
                              ),

                            //  GAP
                            const MSpacingGap(
                              level: SpacingLevel.l0,
                            ),

                            if (subtitle2 != null)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  IconifyIcon(
                                    icon: subtitle2Iconify ??
                                        'tabler:clock-hour-8',
                                    size: 12,
                                    color: typographyLightColor,
                                  ),

                                  //  GAP
                                  const MSpacingGap(
                                    level: SpacingLevel.l0,
                                    symmetric: MSpacingType.horizontal,
                                  ),
                                  Expanded(
                                    child: MText(
                                      text: subtitle2!,
                                      level: MTextLevel.xs,
                                      color: typographyLightColor,
                                      isElipsis: true,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),

                // BADGE STATUS
                BadgeRoundWithOpts(
                  statusOpts: statusOpts,
                  statusValue: statusValue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SkeletonLoading extends StatelessWidget {
  const SkeletonLoading({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ICON

              const Bone.circle(
                size: 32,
              ),

              //  GAP
              const MSpacingGap(
                level: SpacingLevel.l1_5,
                symmetric: MSpacingType.horizontal,
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Skeleton.replace(
                      width: (130 + Random().nextInt(60)).toDouble(),
                      height: 16,
                      child: const SizedBox(),
                    ),

                    //  GAP
                    const MSpacingGap(
                      level: SpacingLevel.l0,
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Bone.circle(
                          size: 12,
                        ),
                        //  GAP
                        const MSpacingGap(
                          level: SpacingLevel.l0,
                          symmetric: MSpacingType.horizontal,
                        ),

                        Skeleton.replace(
                          width: (100 + Random().nextInt(60)).toDouble(),
                          height: 12,
                          child: const SizedBox(),
                        ),
                      ],
                    ),

                    //  GAP
                    const MSpacingGap(
                      level: SpacingLevel.l0,
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Bone.circle(
                          size: 12,
                        ),

                        //  GAP
                        const MSpacingGap(
                          level: SpacingLevel.l0,
                          symmetric: MSpacingType.horizontal,
                        ),

                        Skeleton.replace(
                          width: (90 + Random().nextInt(60)).toDouble(),
                          height: 12,
                          child: const SizedBox(),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        Bone.button(
          width: 81,
          height: 21,
          borderRadius: BorderRadius.circular(12),
        ),
      ],
    );
  }
}

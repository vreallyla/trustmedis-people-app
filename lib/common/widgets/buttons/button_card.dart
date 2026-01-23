import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

enum ButtonCardType { network, assetImage, assetSvg, iconify }

enum ButtonCardLevel { sm, md }

class ButtonCard extends StatelessWidget {
  const ButtonCard({
    super.key,
    this.imageType = ButtonCardType.network,
    this.hasHr = false,
    this.hasChevron = false,
    this.removePaddingBottom = false,
    this.usePadding = false,
    required this.imageUrl,
    required this.title,
    this.titleWidget,
    this.subtitle,
    this.onPressed,
    this.level = ButtonCardLevel.md,
    this.imageBg = Colors.transparent,
    this.imageColor = Colors.red,
  });

  final ButtonCardType imageType;
  final bool hasHr;
  final bool hasChevron;
  final bool removePaddingBottom;
  final bool usePadding;
  final String imageUrl;
  final Color imageBg;
  final Color imageColor;
  final String title;
  final Widget? titleWidget;
  final String? subtitle;
  final ButtonCardLevel level;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    Widget child = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              MSpacingSide(
                rightLevel: SpacingLevel.l2,
                child: Skeleton.replace(
                  replacement: Bone.circle(
                    size: spacingList[SpacingLevel.l4]! + 4,
                  ),
                  child: imageType == ButtonCardType.network
                      ? ImageNetwork(
                          imageUrl: imageUrl,
                          height: spacingList[SpacingLevel.l4]!,
                          width: spacingList[SpacingLevel.l4]!,
                          isRounded: true,
                        )
                      : imageType == ButtonCardType.iconify
                          ? Container(
                              alignment: Alignment.center,
                              height: spacingList[SpacingLevel.l4]!,
                              width: spacingList[SpacingLevel.l4]!,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100.0),
                                color: imageBg,
                              ),
                              child: IconifyIcon(
                                icon: imageUrl,
                                color: imageColor,
                                size: 20,
                              ),
                            )
                          : imageType == ButtonCardType.assetSvg
                              ? Container(
                                  alignment: Alignment.center,
                                  height: spacingList[SpacingLevel.l4]!,
                                  width: spacingList[SpacingLevel.l4]!,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100.0),
                                    color: imageBg,
                                  ),
                                  child: SvgPicture.asset(
                                    imageUrl,
                                    width: 20,
                                    height: 20,
                                  ),
                                )
                              : SizedBox(
                                  child: ClipOval(
                                    child: SizedBox.fromSize(
                                      size: const Size.fromRadius(
                                          17.5), // Image radius
                                      child: Image.asset(
                                        imageUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const MSpacingGap(
                      level: SpacingLevel.l0,
                    ),
                    Skeleton.replace(
                      replacement: Bone.text(
                        words: Random.secure().nextInt(4) + 1,
                      ),
                      child: titleWidget ??
                          MText(
                            text: title,
                            level: ButtonCardLevel.md == level
                                ? MTextLevel.sm
                                : MTextLevel.xs,
                            isBold: true,
                          ),
                    ),
                    const MSpacingGap(
                      level: SpacingLevel.l0,
                    ),
                    subtitle != null
                        ? Skeleton.replace(
                            replacement: Bone.text(
                              words: Random.secure().nextInt(3) + 1,
                            ),
                            child: MText(
                              text: subtitle!,
                              level: ButtonCardLevel.md == level
                                  ? MTextLevel.xs
                                  : MTextLevel.xxs,
                              color: MColors.dark.l2,
                            ),
                          )
                        : const SizedBox()
                  ],
                ),
              ),
            ],
          ),
        ),
        hasChevron
            ? SvgPicture.asset(Assets.iconChevronRight)
            : const SizedBox()
      ],
    );

    return SizedBox(
      width: double.infinity,
      child: InkWell(
        onTap: onPressed != null
            ? () {
                FocusScope.of(context).unfocus();

                return onPressed!();
              }
            : ErrorHelpers().toComingSoon,
        child: Container(
          decoration: BoxDecoration(
              border: Border(
            bottom: BorderSide(
              color: hasHr ? MColors.grey.l2 : Colors.transparent,
              width: hasHr ? 1 : 0,
            ),
          )),
          child: removePaddingBottom && !hasHr && !usePadding
              ? child
              : MSpacingSide(
                  topLevel: hasHr || usePadding
                      ? (level == ButtonCardLevel.md
                          ? SpacingLevel.l2
                          : SpacingLevel.l1)
                      : SpacingLevel.zero,
                  bottomLevel: level == ButtonCardLevel.md
                      ? SpacingLevel.l2
                      : SpacingLevel.l1,
                  child: child,
                ),
        ),
      ),
    );
  }
}

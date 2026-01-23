import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';

class ButtomSheetCavas extends StatelessWidget {
  const ButtomSheetCavas({
    super.key,
    required this.child,
    required this.title,
    this.height,
    this.onBack,
    this.withoutPadding = false,
    this.withoutScroll = false,
  });

  final Widget child;
  final String title;
  final double? height;
  final bool withoutPadding;
  final bool withoutScroll;
  final void Function()? onBack;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: Platform.isAndroid,
      child: Container(
        height: 68 + (height ?? Get.height / 2),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(26.0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // start title section ----------------------------
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey.withAlpha((0.4 * 255).toInt()),
                        width: 1,
                      ),
                    ),
                  ),
                  child: MSpacing(
                    symmetric: MSpacingType.horizontal,
                    level: SpacingLevel.l6,
                    child: MSpacing(
                        symmetric: MSpacingType.vertical,
                        level: SpacingLevel.l2,
                        child: MText(
                          text: title,
                          isBold: true,
                        )),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ButtonIcon(
                        hasBorder: false,
                        onPressed: onBack ?? Get.back,
                        imgUrl: Assets.iconTimes)
                  ],
                ),
              ],
            ),
            // end title section ------------------------------

            // start child section ----------------------------
            Expanded(
              child: withoutScroll
                  ? (withoutPadding
                      ? child
                      : MSpacing(level: SpacingLevel.l2, child: child))
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: withoutPadding
                          ? child
                          : MSpacing(level: SpacingLevel.l2, child: child),
                    ),
            ),
            // end child section ------------------------------
          ],
        ),
      ),
    );
  }
}

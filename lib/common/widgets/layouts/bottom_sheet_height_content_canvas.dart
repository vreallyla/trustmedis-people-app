import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';

/// Bottom sheet scaffold that auto-sizes to its content.
/// - Uses Flexible(fit: FlexFit.loose) so height follows child
/// - No fixed height; will grow up to available space
/// - `onClose` defaults to Get.back()
class XBottomSheetHeightCotentCanvas extends StatelessWidget {
  const XBottomSheetHeightCotentCanvas({
    super.key,
    required this.child,
    required this.title,
    this.onClose,
    this.withoutPadding = false,
    this.withoutScroll = false,
  });

  final Widget child;
  final String title;
  final bool withoutPadding;
  final bool withoutScroll;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: Platform.isAndroid,
      child: Container(
        // No fixed height here — let content define it
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(26.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // allow column to wrap content
          children: [
            // ---------- Title bar ----------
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
                      child: MText(text: title, isBold: true),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ButtonIcon(
                      hasBorder: false,
                      onPressed: onClose ?? Get.back,
                      imgUrl: Assets.iconTimes,
                    ),
                  ],
                ),
              ],
            ),
            // ---------- Content ----------
            Flexible(
              fit: FlexFit.loose, // let it be as tall as needed up to max space
              child: withoutScroll
                  ? (withoutPadding
                      ? child
                      : MSpacing(level: SpacingLevel.l2, child: child))
                  : SingleChildScrollView(
                      // only scroll when allowed
                      padding: withoutPadding
                          ? EdgeInsets.zero
                          : const EdgeInsets.all(
                              0), // keep spacing via MSpacing
                      child: withoutPadding
                          ? child
                          : MSpacing(level: SpacingLevel.l2, child: child),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

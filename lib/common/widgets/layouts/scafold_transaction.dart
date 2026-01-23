import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:iconify_design/iconify_design.dart';

class ScaffoldTransaction extends StatelessWidget {
  const ScaffoldTransaction({
    super.key,
    this.onPlusPressed,
    this.onEditPressed,
    this.onRefresh,
    this.withoutPaddingVertical = false,
    this.noPadding = false,
    required this.title,
    required this.child,
    this.head,
    this.foot,
    this.withScroll = true,
    this.bgColor,
  });

  final String title;
  final bool noPadding;
  final void Function()? onEditPressed;
  final Color? bgColor;
  final void Function()? onPlusPressed;
  final Future<void> Function()? onRefresh;
  final Widget child;
  final bool withoutPaddingVertical;
  final Widget? head;
  final Widget? foot;
  final bool? withScroll;

  @override
  Widget build(BuildContext context) {
    void handdlePlusPressed() {
      if (onPlusPressed != null) {
        return onPlusPressed!();
      }
      ErrorHelpers().toComingSoon();
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white, // background status bar
        statusBarIconBrightness: Brightness.dark, // Android: icon/jam hitam
        statusBarBrightness:
            Brightness.light, // iOS: icon/jam gelap (lihat catatan)
      ),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(0.0),
          child: AppBar(
            toolbarHeight: 0,
            backgroundColor: Colors.white,
          ),
        ),
        body: SafeArea(
          bottom: Platform.isAndroid,
          child: Column(
            children: [
              // START TITLE SECTION ---------------------------------------------
              Container(
                height: 80,
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [MColors.primary.l6, MColors.primary.l8],
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 15.0,
                        spreadRadius: -5.0,
                        offset: Offset(0, 5),
                      ),
                    ]),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // BACK BUTTON
                    IconButton(
                      onPressed: () => Get.back(),
                      padding: EdgeInsets.only(
                          bottom: spacingList[SpacingLevel.l1_5]!),
                      icon: const IconifyIcon(
                        icon: 'tabler:chevron-left',
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                    // TITLE
                    Expanded(
                      child: MSpacingSide(
                        bottomLevel: SpacingLevel.l2_5,
                        child: MText(
                          text: title,
                          color: Colors.white,
                          isBold: true,
                          align: TextAlign.center,
                        ),
                      ),
                    ),
                    // PLUS BUTTON
                    if (onPlusPressed != null)
                      IconButton(
                        onPressed: handdlePlusPressed,
                        padding: EdgeInsets.only(
                            bottom: spacingList[SpacingLevel.l1_5]!),
                        icon: const IconifyIcon(
                          icon: 'tabler:plus',
                          size: 24,
                          color: Colors.white,
                        ),
                      ),

                    // EDIT BUTTON
                    if (onEditPressed != null)
                      IconButton(
                        onPressed: onEditPressed,
                        padding: EdgeInsets.only(
                            bottom: spacingList[SpacingLevel.l1_5]!),
                        icon: const IconifyIcon(
                          icon: 'tabler:edit',
                          size: 24,
                          color: Colors.white,
                        ),
                      ),

                    if (onEditPressed == null && onPlusPressed == null)
                      SizedBox(
                        width: spacingList[SpacingLevel.l6]!,
                      ),
                  ],
                ),
              ),
              // END TITLE SECTION -----------------------------------------------

              // HEAD SECTION ----------------------------------------------------
              if (head != null) head!,

              // GAP
              if (!noPadding)
                const MSpacingGap(
                  level: SpacingLevel.l1,
                ),

              // CHILD SECTION ---------------------------------------------------
              Expanded(
                child: withScroll!
                    ? onRefresh != null
                        ? RefreshIndicator(
                            onRefresh: onRefresh!,
                            child: ListView.builder(
                              itemCount: 1,
                              itemBuilder: (__, ___) => bodyContent(),
                            ),
                          )
                        : bodyContent()
                    : noPadding
                        ? child
                        : MSpacing(
                            level: SpacingLevel.l2,
                            symmetric: withoutPaddingVertical
                                ? MSpacingType.horizontal
                                : null,
                            child: child,
                          ),
              ),

              if (foot != null) foot!,
            ],
          ),
        ),
        backgroundColor: bgColor ?? MColors.grey.l1,
      ),
    );
  }

  SingleChildScrollView bodyContent() {
    return SingleChildScrollView(
      child: MSpacing(
        level: SpacingLevel.l2,
        symmetric: withoutPaddingVertical ? MSpacingType.horizontal : null,
        child: child,
      ),
    );
  }
}

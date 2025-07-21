import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:iconify_design/iconify_design.dart';

class ErrorScafold extends StatelessWidget {
  const ErrorScafold(
      {super.key,
      required this.title,
      required this.detail,
      this.textButton = 'Oke',
      this.onButtonPressed,
      required this.iconAssetPath});

  final String title;
  final String detail;
  final String? textButton;
  final void Function()? onButtonPressed;
  final String iconAssetPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          padding: EdgeInsets.zero,
          icon: const IconifyIcon(
            icon: 'tabler:chevron-left',
            size: 26,
            color: Colors.black,
          ),
        ),
        title: MText(
          text: 'Kembali',
          color: typographyMiddleColor,
          isBold: true,
          level: MTextLevel.md,
        ),
        backgroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle(
          // Status bar color
          statusBarColor: MColors.blueIHC.l1,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
      body: SafeArea(
        child: Container(
          color: MColors.grey.l0,
          child: MSpacing(
            level: SpacingLevel.l3,
            symmetric: MSpacingType.horizontal,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // IMAGE ICON
                  Image.asset(iconAssetPath),
        
                  // GAP
                  const MSpacingGap(
                    level: SpacingLevel.l3,
                  ),
        
                  // TITLE
                  MText(
                    text: title,
                    color: typographyMiddleColor,
                    level: MTextLevel.md,
                    isBold: true,
                  ),
        
                  // GAP
                  const MSpacingGap(
                    level: SpacingLevel.l1,
                  ),
        
                  // DETAIL
                  MText(
                    text: detail,
                    color: typographyLightColor,
                    level: MTextLevel.sm,
                    align: TextAlign.center,
                  ),
        
                  // GAP
                  const MSpacingGap(
                    level: SpacingLevel.l4,
                  ),
        
                  // BUTTON
                  ButtonPrimary(
                    textButton: textButton!,
                    level: ButtonLevel.md,
                    onPressed: () {
                      if (onButtonPressed == null) {
                        return Get.back();
                      }
        
                      onButtonPressed!();
                    },
                    width: double.infinity,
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

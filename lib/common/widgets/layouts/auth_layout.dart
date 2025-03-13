import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/header_logo.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.isSecondary = false,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final bool isSecondary;

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final isKeyboardOpen = keyboardHeight > 0;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(0),
        child: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: MColors.blueIHC.l1,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
      ),
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Stack(
          children: [
            // HEADER LOGO
            AnimatedSlide(
              duration: const Duration(milliseconds: 300),
              offset: isKeyboardOpen
                  ? const Offset(0, -1)
                  : Offset.zero, // Move up when keyboard open
              child: Positioned(
                top: MediaQuery.of(context).padding.top + 16,
                left: 0,
                right: 0,
                child: HeaderLogo(
                    headerImage: isSecondary
                        ? Assets.headerImageGrey
                        : Assets.headerImage),
              ),
            ),

            const SizedBox(height: 16),

            if (!isKeyboardOpen) const Spacer(),

            // CARD LOGIN
            AnimatedPadding(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.only(
                top: !isKeyboardOpen ? Get.height * .3 : 0,
                bottom: 0,
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            MText(
                              text: title,
                              isBold: true,
                              level: MTextLevel.xl,
                              color: Colors.black,
                            ),
                            const SizedBox(height: 4),
                            MText(
                              text: subtitle,
                              level: MTextLevel.sm,
                              color: typographyLightColor,
                            ),
                          ],
                        ),
                      ),

                      // GAP
                      const MSpacingGap(
                        level: SpacingLevel.l5,
                      ),

                      child
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

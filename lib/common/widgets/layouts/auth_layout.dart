import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/header_logo.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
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
    bool isKeyboardOpen() {
      final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
      return keyboardHeight > 0;
    }

    return Scaffold(
      // appBar: PreferredSize(
      //   preferredSize: const Size.fromHeight(0),
      //   child: AppBar(
      //     systemOverlayStyle: SystemUiOverlayStyle(
      //       statusBarColor: MColors.primary.l1,
      //       statusBarIconBrightness: Brightness.dark,
      //     ),
      //   ),
      // ),
      resizeToAvoidBottomInset: false, // Coba ubah ini menjadi false
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: SizedBox(
          child: Column(
            children: [
              // HEADER LOGO
              if (!isKeyboardOpen())
                SizedBox(
                  width: double.infinity,
                  height: Get.height * .3,
                  child: HeaderLogo(
                    headerImage: isSecondary
                        ? Assets.headerImageGrey
                        : Assets.headerImage,
                  ),
                ),

              // Adjust padding when keyboard is open
              // if (!isKeyboardOpen()) const Spacer(),

              // CARD LOGIN
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 16,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: MSpacing(
                          level: SpacingLevel.l2,
                          symmetric: MSpacingType.horizontal,
                          child: Column(
                            children: [
                              MText(
                                text: title,
                                isBold: true,
                                level: MTextLevel.md,
                                color: Colors.black,
                              ),
                              const SizedBox(height: 4),
                              MText(
                                text: subtitle,
                                level: MTextLevel.sm,
                                align: TextAlign.center,
                                color: typographyLightColor,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // GAP
                      const MSpacingGap(
                        level: SpacingLevel.l5,
                      ),

                      // CHILD
                      MSpacing(
                        level: SpacingLevel.l2,
                        symmetric: MSpacingType.horizontal,
                        child: child,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

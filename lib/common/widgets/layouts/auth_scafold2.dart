import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class AuthScafold2 extends StatelessWidget {
  const AuthScafold2({
    super.key,
    required this.title,
    this.spaceLogoNContent = 32,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final double spaceLogoNContent;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(0.0),
        child: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle(
            // Status bar color
            statusBarColor: MColors.primary.l1,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              // START HEAD ---------------------------------------------
              Container(
                color: MColors.grey.l1,
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    // SPLASH COLORS
                    Image.asset(
                      Assets.splashColors2,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
        
                    // LOGO
                    MSpacingSide(
                      bottomLevel: SpacingLevel.l0,
                      child: Image.asset(
                        Assets.logo1,
                        height: 112,
                      ),
                    ),
                  ],
                ),
              ),
              // END HEAD -----------------------------------------------
              // START BODY ---------------------------------------------
              Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacingList[SpacingLevel.l2]!,
                  ),
                  child: Column(children: [
                    // GAP
                    SizedBox(
                      height: spaceLogoNContent,
                    ),
        
                    // TITLE
                    MText(
                      text: title,
                      isBold: true,
                      level: MTextLevel.xl,
                      color: Colors.black,
                    ),
        
                    // GAP
                    const MSpacingGap(
                      level: SpacingLevel.l1,
                    ),
        
                    // SUBTITLE
                    MText(
                      text: subtitle,
                      level: MTextLevel.sm,
                      color: typographyLightColor,
                    ),
        
                    // GAP
                    const MSpacingGap(
                      level: SpacingLevel.l5,
                    ),
        
                    // CHILD
                    child,
                  ]))
              // END BODY -----------------------------------------------
            ],
          ),
        ),
      ),
    );
  }
}

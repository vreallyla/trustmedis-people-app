import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_vars.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class MDialogCanvas extends StatelessWidget {
  const MDialogCanvas({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
    this.contentWidget,
    required this.footerWidget,
    this.addHeight = 0,
  });

  final String title;
  final String message;
  final Widget? footerWidget;
  final Widget? contentWidget;
  final String icon;
  final double addHeight;

  @override
  Widget build(BuildContext context) {
    final vars = MDialogVars();

    return Center(
      child: SizedBox(
        width: vars.getWidth(),
        height: vars.getHeight(title, message) + addHeight,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // START: CONTENT SECTION
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: vars.paddingDefault),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(vars.borderRadius),
                      topLeft: Radius.circular(vars.borderRadius),
                      bottomLeft: Radius.circular(
                          footerWidget == null ? vars.borderRadius : 0),
                      bottomRight: Radius.circular(
                          footerWidget == null ? vars.borderRadius : 0),
                    )),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 28,
                      ),
                      SvgPicture.asset(
                        icon,
                        height: 84,
                      ),
                      const SizedBox(
                        height: 24,
                      ),

                      // TITLE
                      MText(
                        text: title,
                        align: TextAlign.center,
                        level: MTextLevel.md,
                        isBold: true,
                      ),

                      // GAP
                      const MSpacingGap(
                        level: SpacingLevel.l1,
                      ),

                      // SUBTITLE
                      MText(
                        text: message,
                        align: TextAlign.center,
                        level: MTextLevel.sm,
                        color: typographyLightColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // END: CONTENT SECTION

            // START: CONTENT
            if (contentWidget != null) contentWidget!,
            // END: CONTENT

            // START: FOOTER SECTION
            footerWidget != null
                ? Container(
                    decoration: BoxDecoration(
                        color: MColors.grey.l0,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(vars.borderRadius),
                          bottomRight: Radius.circular(vars.borderRadius),
                        )),
                    padding: EdgeInsets.all(vars.paddingDefault),
                    child: footerWidget,
                  )
                : const SizedBox()
            // END: FOOTER SECTION
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_heading.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_heading_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

class CardTime extends StatelessWidget {
  const CardTime({
    super.key,
    required this.title,
    required this.timeClock,
    required this.imgUrl,
    required this.bg,
    required this.textColor,
  });

  final String title;
  final String timeClock;
  final String imgUrl;
  final Color bg;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return CardCanvas(
      withoutPadding: true,
      child: MSpacing(
        symmetric: MSpacingType.horizontal,
        level: SpacingLevel.l2,
        child: MSpacing(
          symmetric: MSpacingType.vertical,
          level: SpacingLevel.l1,
          child: Column(
            children: [
              // START: TITLE BADGE
              CardCanvas(
                withoutPadding: true,
                bg: bg,
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // START: CLOCK ICON
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                        ),
                        child: SvgPicture.asset(
                          imgUrl,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      // END: CLOCK ICON

                      // START: GAP
                      const MSpacingGap(
                        symmetric: MSpacingType.horizontal,
                        level: SpacingLevel.l0,
                      ),
                      // END: GAP

                      // START: TITLE
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 1.5,
                        ),
                        child: MText(
                          text: title,
                          color: textColor,
                          level: MTextLevel.xs,
                        ),
                      ),
                      // END: TITLE
                    ]),
              ),
              // END: TITLE BADGE

              MSpacingSide(
                topLevel: SpacingLevel.l1,
                child: MTextHeading(
                  text: timeClock,
                  color: textColor,
                  // isBold: true,
                  level: MTextHeadingLevel.l4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

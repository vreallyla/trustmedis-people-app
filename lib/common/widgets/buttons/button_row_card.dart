import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/models/button_row_card_model.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class ButtonRowCard extends StatelessWidget {
  const ButtonRowCard({super.key, required this.data});

  final ButtonRowCardModel data;

  @override
  Widget build(BuildContext context) {
    void beforePressed() {
      if (data.onPressed == null) {
        return ErrorHelpers().toComingSoon();
      }
      FocusScope.of(context).unfocus();

      data.onPressed!();
    }

    return InkWell(
      onTap: beforePressed,
      child: Column(
        children: [
          // START ROW ---------------------------------------------
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: spacingList[SpacingLevel.l2]!,
              vertical: spacingList[SpacingLevel.l1]!,
            ),
            child: Row(
              children: [
                // PHOTO
                Photo(data: data),

                // GAP
                const MSpacingGap(
                  level: SpacingLevel.l2,
                  symmetric: MSpacingType.horizontal,
                ),

                // START TEXT ---------------------------------------------
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TITLE
                    MText(
                      text: data.title,
                      level: MTextLevel.xs,
                      color: typographyDefaultColor,
                      isBold: true,
                    ),

                    // GAP
                    const MSpacingGap(
                      level: SpacingLevel.l0,
                    ),

                    // SUBTITLE
                    MText(
                      text: data.subtitle,
                      level: MTextLevel.xs,
                      color: typographyLightColor,
                    ),
                  ],
                )
                // END TEXT -----------------------------------------------
              ],
            ),
          ),
          // END ROW -----------------------------------------------

          // GAP
          const MSpacingGap(
            level: SpacingLevel.l1,
          ),
        ],
      ),
    );
  }
}

class Photo extends StatelessWidget {
  const Photo({
    super.key,
    required this.data,
  });

  final ButtonRowCardModel data;

  @override
  Widget build(BuildContext context) {
    final double width = spacingList[SpacingLevel.l4]!;
    final double height = spacingList[SpacingLevel.l4]!;

    // image from assets
    if (data.imageLocal != null) {
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: AssetImage(data.imageLocal!),
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    // image from svg
    if (data.svgLocal != null) {
      return Container(
          width: width,
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: data.imageBg ?? Colors.grey[200],
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            data.svgLocal!,
            width: width - 12,
          ));
    }

    // image from network
    if (data.imageUrl != null) {
      return ImageNetwork(
        imageUrl: data.imageUrl!,
        width: width,
        height: height,
        isRounded: true,
      );
    }

    // image from widget custom
    if (data.imageCustom != null) {
      return Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: data.imageBg ?? Colors.grey[200],
          shape: BoxShape.circle,
        ),
        child: data.imageCustom!,
      );
    }

    // default image
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          image: AssetImage(Assets.noImage),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class CardNoData2 extends StatelessWidget {
  const CardNoData2({super.key, required this.data});

  final CardNoDataModel data;

  @override
  Widget build(BuildContext context) {
    final String image = data.imageAsset ?? data.defaultNoDataImage;
    final bool isSvg = image.contains('.svg') || image.contains('.SVG');

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // IMAGE
        if (isSvg)
          SvgPicture.asset(
            image,
            width: 100,
            height: 100,
          )
        else
          Image.asset(
            image,
            width: 100,
            height: 100,
          ),

        // GAP
        const MSpacingGap(
          level: SpacingLevel.l3,
        ),

        // TITLE
        MText(
          text: data.title,
          level: MTextLevel.md,
          isBold: true,
          color: typographyMiddleColor,
          align: TextAlign.center,
        ),

        // GAP
        const MSpacingGap(
          level: SpacingLevel.l0,
        ),

        // SUBTITLE
        MText(
          text: data.subtitle,
          level: MTextLevel.sm,
          color: typographyLightColor,
          align: TextAlign.center,
        ),

        // GAP
        const MSpacingGap(
          level: SpacingLevel.l2,
        ),

        // BUTTON
        if (data.withBtn)
          ButtonPrimary(
            width: data.btnWidth,
            textButton: data.btnText,
            onPressed: data.onClickBtn,
            level: ButtonLevel.md,
          ),
      ],
    );
  }
}

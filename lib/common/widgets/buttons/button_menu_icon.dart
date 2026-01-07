import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ButtonMenuIcon extends StatelessWidget {
  const ButtonMenuIcon({
    super.key,
    this.onPressed,
    required this.title,
    required this.imgUrl,
    required this.imgBg,
  });

  final void Function()? onPressed;
  final String title;
  final String imgUrl;
  final Color imgBg;

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed != null
            ? () {
                FocusScope.of(context).unfocus();

                return onPressed!();
              }
            : ErrorHelpers().toComingSoon,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: const Size(0, 0),
        ),
        child: Column(
          children: [
            // START: ICON
            Container(
              alignment: Alignment.center,
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(40)),
                color: imgBg,
              ),
              child: SvgPicture.asset(
                imgUrl,
                width: 24,
                height: 24,
              ),
            ),
            // END: ICON

            // START: GAP
            const MSpacingGap(),
            // END: GAP

            // START: TITLE
            MText(
              text: title,
              level: MTextLevel.xs,
              color: MColors.dark.l6,
            ),
            // START: END
          ],
        ));
  }
}

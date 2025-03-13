import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/models/home_menu_button_model.dart';

class HomeMenuIcon extends StatelessWidget {
  const HomeMenuIcon({
    super.key,
    required this.data,
  });

  final HomeMenuButtonModel data;

  @override
  Widget build(BuildContext context) {
    // final attendanceC = Get.find<CardAttendanceController>();
    final double diameter = spacingList[SpacingLevel.l6]!;
    return Expanded(
      child: InkWell(
        onTap: data.onTap,
        child: Column(
          children: [
            // START ICON ---------------------------------------------
            Container(
              height: diameter,
              width: diameter,
              padding: EdgeInsets.all(spacingList[SpacingLevel.l1_5]!),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(diameter),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: data.colorGradients,
                ),
              ),
              child: SvgPicture.asset(
                data.iconPath,
              ),
            ),
            // END ICON -----------------------------------------------

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l1,
            ),

            // TEXT
            MText(
              text: data.title,
              isBold: true,
              level: MTextLevel.xs,
              color: typographyDefaultColor,
            )
          ],
        ),
      ),
    );
  }
}

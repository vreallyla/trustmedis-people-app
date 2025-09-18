import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class CardList extends StatelessWidget {
  const CardList({
    super.key,
    required this.title,
    this.noDataMsg = 'Tidak ada pengajuan',
    this.children = const [],
    this.onPressViewAll,
  });

  final String title;
  final String noDataMsg;
  final List<Widget> children;
  final void Function()? onPressViewAll;

  @override
  Widget build(BuildContext context) {
    double getHeight() {
      const double headHeight = 52;
      const double tailHeight = 8;
      // todo:: change to children length
      final double bodyHeight =
          children.isNotEmpty ? children.length * 48 : 156;

      Logger().info({children.length, bodyHeight});
      return headHeight + tailHeight + bodyHeight;
    }

    return Container(
      width: double.infinity,
      height: getHeight(),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: MColors.grey.l2, width: 1),
        borderRadius: const BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      child: Column(
        children: [
          // START HEADER SECTION ------------------------------------
          Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                alignment: Alignment.centerLeft,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: MColors.grey.l2,
                      width: 1,
                    ),
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacingList[SpacingLevel.l2]!,
                    vertical: spacingList[SpacingLevel.l1_5]!,
                  ),
                  child: MText(
                    text: title,
                    level: MTextLevel.sm,
                    isBold: true,
                    isElipsis: true,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: DialogHelpers().commingSoon,
                    child: MText(
                      text: 'Lihat semua',
                      level: MTextLevel.xs,
                      color: MColors.secondary.l6,
                      isBold: true,
                    ),
                  ),
                  const MSpacingGap(
                    symmetric: MSpacingType.horizontal,
                    level: SpacingLevel.l2,
                  ),
                ],
              ),
            ],
          ),
          // END HEADER SECTION --------------------------------------

          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: spacingList[SpacingLevel.l2]!,
                vertical: spacingList[SpacingLevel.l1]!,
              ),
              child: children.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(Assets.iconNoContent1),
                        const MSpacingGap(),
                        MText(
                          text: noDataMsg,
                          level: MTextLevel.sm,
                          color: typographyLightMoreColor,
                        )
                      ],
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: children,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

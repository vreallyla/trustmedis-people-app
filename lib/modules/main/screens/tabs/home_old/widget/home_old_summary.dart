import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_list.dart';

import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HomeSummary extends StatelessWidget {
  const HomeSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: MSpacingSide(
              leftLevel: SpacingLevel.l2,
              rightLevel: SpacingLevel.l2,
              bottomLevel: SpacingLevel.l5,
              child: Column(
                children: [
                  CardList(
                    title: 'Announcement',
                    children: [
                      ButtonCard(
                        onPressed: () {
                          // DialogHelpers().commingSoon();
                          Get.toNamed(
                              '${RouteKeys().rFcm}?id=5&shiftApprovalId=13');
                        },
                        level: ButtonCardLevel.sm,
                        title: 'Confirmed Your Regist',
                        subtitle: '22 December 2022',
                        imageUrl: 'https://ui-avatars.com/api/?name=Sr%20na',
                      ),
                      ButtonCard(
                        onPressed: DialogHelpers().commingSoon,
                        level: ButtonCardLevel.sm,
                        title: 'Check Out Reminder',
                        subtitle: '22 December 2022',
                        imageUrl: Assets.iconClockOut,
                        imageType: ButtonCardType.assetSvg,
                        imageBg: MColors.red.l0,
                      ),
                      ButtonCard(
                        onPressed: DialogHelpers().commingSoon,
                        level: ButtonCardLevel.sm,
                        title: 'Confirmed Your Regist',
                        subtitle: '22 December 2022',
                        imageUrl: 'https://ui-avatars.com/api/?name=Yuk%20na',
                      ),
                      ButtonCard(
                        onPressed: DialogHelpers().commingSoon,
                        level: ButtonCardLevel.sm,
                        removePaddingBottom: true,
                        title: 'Check Out Reminder',
                        subtitle: '22 December 2022',
                        imageUrl: Assets.iconClockOut,
                        imageType: ButtonCardType.assetSvg,
                        imageBg: MColors.red.l0,
                      ),
                    ],
                  ),
                  const MSpacingGap(
                    level: SpacingLevel.l2,
                  ),
                  const CardList(
                    title: 'Request',
                    noDataMsg: 'No request today',
                  )
                ],
              )),
        ),
      ],
    );
  }
}

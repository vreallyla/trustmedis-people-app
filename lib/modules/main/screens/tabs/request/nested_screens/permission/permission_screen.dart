import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_basic.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/permission_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/widgets/permission_add_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/widgets/permission_filter_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({super.key});

  List<Row> dataWidget() {
    return PermissionVars.data
        .map(
            (e) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(
                    child: ButtonCard(
                      imageUrl: Assets.iconprofileBlue,
                      imageBg: MColors.blue.l0,
                      title: e.title,
                      subtitle: e.subtitle,
                      imageType: ButtonCardType.assetSvg,
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  BadgeBasic(
                    text: e.badge.text,
                    imgUrl: e.badge.imgUrl,
                    bgColor: e.badge.bgColor,
                    textColor: e.badge.textColor,
                  )
                ]))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return RequestNestedScafold(
        title: 'Permission',
        actions: [
          ButtonIcon(
            onPressed: () =>
                Get.bottomSheet(const PermissionFilterBottomSheet()),
            imgUrl: Assets.iconFilterBlack,
            hasBorder: false,
          ),
          ButtonIcon(
            onPressed: () => Get.bottomSheet(
              const PermissionAddBottomSheet(),
              isScrollControlled: true,
            ),
            imgUrl: Assets.iconPlusBlack,
            width: 46,
            hasBorder: false,
          ),
          const MSpacingGap(
            level: SpacingLevel.l2,
            symmetric: MSpacingType.horizontal,
          ),
        ],
        child: Column(
          children: dataWidget(),
        ));
  }
}

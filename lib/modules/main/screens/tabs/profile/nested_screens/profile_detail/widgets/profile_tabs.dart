import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ProfileTabs extends StatelessWidget {
  const ProfileTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileDetailController>();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: spacingList[SpacingLevel.l1]!),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: MColors.grey.l3, width: 1)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: ProfileDetailVars()
                .tabs
                .mapIndexed(
                  (i, e) => InkWell(
                    onTap: () {
                      if (![0, 1, 2, 3, 4, 5].contains(i)) {
                        return ErrorHelpers().toComingSoon();
                      }

                      Logger().info('Tab Active: ${e.value}');

                      c.tabActive.value = e.value;
                    },
                    child: Container(
                      padding: EdgeInsets.all(spacingList[SpacingLevel.l1_5]!),
                      decoration: e.value != c.tabActive.value
                          ? null
                          : BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: MColors.blueIHC.l6,
                                  width: 1,
                                ),
                              ),
                            ),
                      child: MText(
                        text: e.label,
                        level: MTextLevel.xs,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}

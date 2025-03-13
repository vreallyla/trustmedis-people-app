import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/responsive_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';

class PlusShortcutBottomSheet extends StatelessWidget {
  const PlusShortcutBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelpers();

    final controller = Get.find<MainController>();

    int getGridCount() {
      return responsive.parse(w1: 5, w2: 6, w3: 4).toInt();
    }

    return ButtomSheetCavas(
        title: 'Add',
        withoutPadding: true,
        height: 90 +
            (92 *
                    (controller.menuIconBtnSelectionBasedRoles().length /
                            getGridCount())
                        .toDouble()
                        .ceil())
                .toDouble(),
        child: Column(
          children: [
            Obx(
              () => controller.authC.isStaff()
                  ? MSpacing(
                      symmetric: MSpacingType.vertical,
                      level: SpacingLevel.l2,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: controller.menuIconBtnSelectionBasedRoles(
                                needBack: true),
                          ),

                          //  START:GAP
                          const MSpacingGap(
                            level: SpacingLevel.l2,
                          )
                          //  END:GAP
                        ],
                      ),
                    )
                  : GridView.count(
                      shrinkWrap: true,
                      primary: false,
                      padding: const EdgeInsets.all(16),
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 0,
                      crossAxisCount: getGridCount(),
                      children: controller.menuIconBtnSelectionBasedRoles(
                          needBack: true),
                    ),
            ),
            MSpacingSide(
              leftLevel: SpacingLevel.l2,
              rightLevel: SpacingLevel.l2,
              bottomLevel: SpacingLevel.l2,
              child: ButtonPrimary(
                textButton: 'Close',
                onPressed: Get.back,
                isSoft: true,
                width: double.infinity,
              ),
            )
          ],
        ));
  }
}

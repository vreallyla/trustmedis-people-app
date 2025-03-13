import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_input_preview.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/permission_confirm/permission_confirm_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PermissionConfirmScreen extends StatelessWidget {
  const PermissionConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PermissionConfirmController());

    return ScafoldMain(
      title: 'Switch Shift',
      backEvent: () => Get.back(),
      child: MSpacing(
        level: SpacingLevel.l2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: RefreshIndicator(
                  onRefresh: controller.getProfiles,
                  child: Obx(
                    () => ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: controller.vars.value.data.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Obx(
                            () => Skeletonizer(
                              // enabled: controller.isLoading(),
                              enabled: false,
                              child: MTextInputPreview(
                                label: controller.vars.value.data[index].label,
                                value:
                                    controller.vars.value.data[index].value ??
                                        'loading holder space line',
                              ),
                            ),
                          );
                        }),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ButtonBorder(
                    textButton: 'Reject',
                    level: ButtonLevel.md,
                    onPressed: DialogHelpers().commingSoon,
                    width: double.infinity,
                    isDanger: true,
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: ButtonPrimary(
                    textButton: 'Approve',
                    level: ButtonLevel.md,
                    onPressed: DialogHelpers().commingSoon,
                    width: double.infinity,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

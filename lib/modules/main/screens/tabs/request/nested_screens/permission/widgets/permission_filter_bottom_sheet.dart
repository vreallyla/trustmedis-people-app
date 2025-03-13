import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_exc.dart';

import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/controllers/permission_filter_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/permission_vars.dart';

class PermissionFilterBottomSheet extends StatelessWidget {
  const PermissionFilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PermissionFilterController());

    final kStatus = PermissionFilterController.kStatus;

    return ButtomSheetCavas(
      height: 167,
      title: 'Filter',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 86,
            child: InputButtonGroup(
              formHelpers: controller.formHelpers,
              label: 'Status',
              name: kStatus,
              data: PermissionVars.statusOpts,
              minOneSelected: true,
              values: controller.formHelpers.getButtonGroupValues(kStatus),
            ),
          ),
          // START: FOOTER BUTTON
          ButtonBackOrExc(
            bgColor: Colors.white,
            hasTopPadding: true,
            labelBack: 'Reset',
            labelExc: 'Apply',
            onBack: DialogHelpers().commingSoon,
            onExc: DialogHelpers().commingSoon,
          ),
          // END: FOOTER BUTTON
        ],
      ),
    );
  }
}

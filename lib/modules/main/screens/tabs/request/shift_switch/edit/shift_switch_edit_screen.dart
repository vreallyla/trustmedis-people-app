import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/edit/shift_switch_edit_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/edit/widgets/shift_switch_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchEditScreen extends StatelessWidget {
  const ShiftSwitchEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ShiftSwitchEditController());

    return ScaffoldTransaction(
      title: ShiftSwitchVars.editTitle,
      foot: Obx(() => c.isLoadDataPending.value
          ? const SizedBox()
          : ButtonBackOrSubmitForm(
              onSubmit: c.onSubmit,
              isLoading: c.isSubmitData.value,
            )),
      child: const ShiftSwitchForm(),
    );
  }
}

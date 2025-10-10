import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/new/shift_switch_new_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/new/widgets/shift_switch_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchNewScreen extends StatelessWidget {
  const ShiftSwitchNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ShiftSwitchNewController());

    return ScaffoldTransaction(
      title: ShiftSwitchVars.createTitle,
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

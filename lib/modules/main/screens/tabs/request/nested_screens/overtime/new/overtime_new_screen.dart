import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/new/overtime_new_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/new/widgets/overtime_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeNewScreen extends StatelessWidget {
  const OvertimeNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(OvertimeNewController());

    return ScaffoldTransaction(
      title: OvertimeVars.title,
      foot: Obx(() => c.isLoadDataPending.value
          ? const SizedBox()
          : ButtonBackOrSubmitForm(
              onSubmit: c.onSubmit,
              isLoading: c.isSubmitData.value,
            )),
      child: const OvertimeForm(),
    );
  }
}

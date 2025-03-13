import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/new/leave_new_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/new/widgets/leave_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveNewScreen extends StatelessWidget {
  const LeaveNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(LeaveNewController());

    return ScaffoldTransaction(
      title: LeaveVars.title,
      foot: Obx(() => c.isLoadDataPending.value
          ? const SizedBox()
          : ButtonBackOrSubmitForm(
              onSubmit: c.onSubmit,
              isLoading: c.isSubmitData.value,
            )),
      child: const LeaveForm(),
    );
  }
}

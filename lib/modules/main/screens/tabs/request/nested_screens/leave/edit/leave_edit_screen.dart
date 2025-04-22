import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/edit/leave_edit_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/edit/widgets/leave_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveEditScreen extends StatelessWidget {
  const LeaveEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(LeaveEditController());

    return ScaffoldTransaction(
      title: LeaveVars.editTitle,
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

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/new/forgot_overtime_new_controller.dart';

import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/new/widgets/forgot_overtime_form.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';

class ForgotOvertimeNewScreen extends StatelessWidget {
  const ForgotOvertimeNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotOvertimeNewController());

    return ScaffoldTransaction(
      title: ForgotOvertimeVars.title,
      foot: Obx(() => c.isLoadDataPending.value
          ? const SizedBox()
          : ButtonBackOrSubmitForm(
              onSubmit: c.onSubmit,
              isLoading: c.isSubmitData.value,
            )),
      child: const ForgotOvertimeForm(),
    );
  }
}

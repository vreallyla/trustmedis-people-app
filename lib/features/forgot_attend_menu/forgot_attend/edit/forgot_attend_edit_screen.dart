import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/edit/forgot_attend_edit_controller.dart';

import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/edit/widgets/forgot_attend_form.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';

class ForgotAttendEditScreen extends StatelessWidget {
  const ForgotAttendEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotAttendEditController());

    return ScaffoldTransaction(
      title: ForgotAttendVars.editTitle,
      foot: Obx(() => c.isLoadDataPending.value
          ? const SizedBox()
          : ButtonBackOrSubmitForm(
              onSubmit: c.onSubmit,
              isLoading: c.isSubmitData.value,
            )),
      child: const ForgotAttendForm(),
    );
  }
}

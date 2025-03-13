import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/new/forgot_attend_new_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/new/widgets/forgot_attend_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/forgot_attend_vars.dart';

class ForgotAttendNewScreen extends StatelessWidget {
  const ForgotAttendNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotAttendNewController());

    return ScaffoldTransaction(
      title: ForgotAttendVars.title,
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

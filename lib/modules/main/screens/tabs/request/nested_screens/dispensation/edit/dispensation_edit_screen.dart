import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/edit/dispensation_edit_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/edit/widgets/dispensation_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationEditScreen extends StatelessWidget {
  const DispensationEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DispensationEditController());

    return ScaffoldTransaction(
      title: DispensationVars.editTitle,
      foot: Obx(() => c.isLoadDataPending.value
          ? const SizedBox()
          : ButtonBackOrSubmitForm(
              onSubmit: c.onSubmit,
              isLoading: c.isSubmitData.value,
            )),
      child: const DispensationForm(),
    );
  }
}

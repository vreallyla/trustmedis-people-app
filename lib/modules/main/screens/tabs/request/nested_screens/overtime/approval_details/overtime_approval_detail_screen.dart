import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/approval_details/overtime_approval_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/approval_details/widgets/overtime_approval_details.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeApprovalDetailScreen extends StatelessWidget {
  const OvertimeApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(OvertimeApprovalDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${OvertimeVars.title}",
      foot: Obx(
        () {
          final isCancelled = c.details[OvertimeVars.status] == 'CANCELLED';

          return c.loading.value || c.isConfirmed.value
              ? const SizedBox()
              : ButtonBackOrSubmitForm(
                  onSubmit: () => c.onOpenForm(OvertimeApprovalStatus.approved),
                  onBack: () => c.onOpenForm(OvertimeApprovalStatus.rejected),
                  textSubmit: 'Disetujui',
                  textBack: 'Ditolak',
                  isBackDisabled: isCancelled,
                  isSubmitDisabled: isCancelled,
                );
        },
      ),
      child: const OvertimeApprovalDetails(),
    );
  }
}

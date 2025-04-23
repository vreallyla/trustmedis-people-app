import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/approval_details/forgot_overtime_approval_detail_controller.dart';

import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/widgets/forgot_overtime_details.dart';

class ForgotOvertimeApprovalDetailScreen extends StatelessWidget {
  const ForgotOvertimeApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotOvertimeApprovalDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${ForgotOvertimeVars.title}",
      foot: Obx(
        () {
          final isCancelled =
              c.forgotOvertimeDetails[ForgotOvertimeVars.status] == 'CANCELLED';

          return c.loading.value || c.isConfirmed.value
              ? const SizedBox()
              : ButtonBackOrSubmitForm(
                  onSubmit: () =>
                      c.onOpenForm(ForgotOvertimeApprovalStatus.approved),
                  onBack: () =>
                      c.onOpenForm(ForgotOvertimeApprovalStatus.rejected),
                  textSubmit: 'Disetujui',
                  textBack: 'Ditolak',
                  isBackDisabled: isCancelled,
                  isSubmitDisabled: isCancelled,
                );
        },
      ),
      child: Obx(
        () => ForgotOvertimeDetails(
          isLoading: c.loading.value,
          employeeCode: c.employeeDetails[ForgotOvertimeVars.employeeCode],
          employeeName: c.employeeDetails[ForgotOvertimeVars.employeeName],
          division: (c.employeeDetails['divisi'] ?? {})['name'] ?? '-',
          subDivision: (c.employeeDetails['subDivisi'] ?? {})['name'] ?? '-',
          checkinTime: c.forgotOvertimeDetails[ForgotOvertimeVars.checkinTime],
          checkoutTime:
              c.forgotOvertimeDetails[ForgotOvertimeVars.checkoutTime],
          description: c.forgotOvertimeDetails[ForgotOvertimeVars.description],
          type: c.forgotOvertimeDetails[ForgotOvertimeVars.type],
          status: c.forgotOvertimeDetails[ForgotOvertimeVars.status],
          entryDate: c.forgotOvertimeDetails[ForgotOvertimeVars.entryDate],
          exitDate: c.forgotOvertimeDetails[ForgotOvertimeVars.exitDate],
          comment: c.forgotOvertimeDetails[ForgotOvertimeVars.status] ==
                  'CANCELLED'
              ? c.forgotOvertimeDetails[ForgotOvertimeVars.cancellationReason]
              : c.details[ForgotOvertimeVars.comment],
        ),
      ),
    );
  }
}

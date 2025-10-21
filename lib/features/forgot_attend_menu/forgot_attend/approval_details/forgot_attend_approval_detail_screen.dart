import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/approval_details/forgot_attend_approval_detail_controller.dart';

import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/widgets/forgot_attend_details.dart';

class ForgotAttendApprovalDetailScreen extends StatelessWidget {
  const ForgotAttendApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotAttendApprovalDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${ForgotAttendVars.title}",
      foot: Obx(() {
        final isCanceled =
            c.forgotAttendDetails[ForgotAttendVars.status] == 'CANCELLED';

        return c.loading.value || c.isConfirmed.value
            ? const SizedBox()
            : ButtonBackOrSubmitForm(
                onSubmit: () =>
                    c.onOpenForm(ForgotAttendApprovalStatus.approved),
                onBack: () => c.onOpenForm(ForgotAttendApprovalStatus.rejected),
                textSubmit: 'Disetujui',
                textBack: 'Ditolak',
                isBackDisabled: isCanceled && !c.isApproveable.value,
                isSubmitDisabled: isCanceled && !c.isApproveable.value,
              );
      }),
      child: Obx(
        () => ForgotAttendDetails(
            isLoading: c.loading.value,
            employeeCode: c.employeeDetails[ForgotAttendVars.employeeCode],
            employeeName: c.employeeDetails[ForgotAttendVars.employeeName],
            division: (c.employeeDetails['divisi'] ?? {})['name'] ?? '-',
            subDivision: (c.employeeDetails['subDivisi'] ?? {})['name'] ?? '-',
            checkinTime: c.forgotAttendDetails[ForgotAttendVars.checkinTime],
            checkoutTime: c.forgotAttendDetails[ForgotAttendVars.checkoutTime],
            description: c.forgotAttendDetails[ForgotAttendVars.description],
            type: c.forgotAttendDetails[ForgotAttendVars.type],
            status: c.forgotAttendDetails[ForgotAttendVars.status],
            entryDate: c.forgotAttendDetails[ForgotAttendVars.entryDate],
            exitDate: c.forgotAttendDetails[ForgotAttendVars.exitDate],
            comment:
                c.forgotAttendDetails[ForgotAttendVars.status] == 'CANCELLED'
                    ? c.forgotAttendDetails[ForgotAttendVars.cancellationReason]
                    : c.details[ForgotAttendVars.comment],
            approvers: (c.forgotAttendDetails['approvals'] ?? [])
                .map<CardApproverModel>((e) {
              final emp = e['employee'] ?? {};
              final pos = emp?['jabatan']?['jabatan_nama'];
              return CardApproverModel(
                name: emp['pegawaiNama'] ?? 'Nama Kosong',
                position: pos ?? 'Posisi Kosong',
                status: CardApproverModel.setStatus(e['status'] ?? ''),
                description: e[ForgotAttendVars.comment] ?? '',
                imageUrl: emp?['filePhoto']?['pathUrl'],
              );
            }).toList()),
      ),
    );
  }
}

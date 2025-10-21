import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/req_details/forgot_attend_req_detail_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/widgets/forgot_attend_details.dart';

class ForgotAttendReqDetailScreen extends StatelessWidget {
  const ForgotAttendReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotAttendReqDetailController());

    return ScaffoldTransaction(
        onRefresh: () async => await c.getDetails(),
        title: "Detil ${ForgotAttendVars.title}",
        foot: Obx(
          () {
            final isDisabled = !['PENDING'].contains(
              c.details[ForgotAttendVars.status],
            );

            return c.loading.value
                ? const SizedBox()
                : ButtonBackOrSubmitForm(
                    isSubmitDisabled: isDisabled,
                    isBackDisabled: isDisabled,
                    onSubmit: c.onEdit,
                    onBack: c.onOpenCancelFormBottomSheet,
                    textSubmit: 'Ubah',
                    textBack: 'Batalkan',
                    isBackLoading: c.loadingCancel.value,
                  );
          },
        ),
        child: Obx(() {
          final kEmployeeCode =
              c.employeeDetails[ForgotAttendVars.employeeCode];
          final kEmployeeName =
              c.employeeDetails[ForgotAttendVars.employeeName];
          final kCheckinTime = c.details[ForgotAttendVars.checkinTime];
          final kCheckoutTime = c.details[ForgotAttendVars.checkoutTime];
          final kDescription = c.details[ForgotAttendVars.description];
          final kEntryDate = c.details[ForgotAttendVars.entryDate];
          final kExitDate = c.details[ForgotAttendVars.exitDate];
          final kType = c.details[ForgotAttendVars.type];
          final kStatus = c.details[ForgotAttendVars.status];
          final kComment = c.comment.value;

          return ForgotAttendDetails(
              isLoading: c.loading.value,
              employeeCode: kEmployeeCode,
              employeeName: kEmployeeName,
              checkinTime: kCheckinTime,
              division: (c.employeeDetails['divisi'] ?? {})['name'] ?? '-',
              subDivision:
                  (c.employeeDetails['subDivisi'] ?? {})['name'] ?? '-',
              checkoutTime: kCheckoutTime,
              description: kDescription,
              entryDate: kEntryDate,
              exitDate: kExitDate,
              type: kType,
              status: kStatus,
              comment: c.details[ForgotAttendVars.status] == 'CANCELLED'
                  ? c.details[ForgotAttendVars.cancellationReason]
                  : kComment,
              approvers:
                  (c.details['approvals'] ?? []).map<CardApproverModel>((e) {
                final emp = e['employee'] ?? {};
                final pos = emp['jabatan']?['jabatan_nama'];
                return CardApproverModel(
                  name: emp[ForgotAttendVars.employeeName] ?? 'Nama Kosong',
                  position: pos ?? 'Posisi Kosong',
                  status: CardApproverModel.setStatus(e['status'] ?? ''),
                  description: e[ForgotAttendVars.comment] ?? '',
                  imageUrl: emp?['filePhoto']?['pathUrl'],
                );
              }).toList());
        }));
  }
}

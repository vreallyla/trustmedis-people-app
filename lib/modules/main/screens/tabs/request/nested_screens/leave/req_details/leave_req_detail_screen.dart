import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/req_details/leave_req_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/widgets/leave_details.dart';

class LeaveReqDetailScreen extends StatelessWidget {
  const LeaveReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(LeaveReqDetailController());

    return ScaffoldTransaction(
        onRefresh: () async => await c.getDetails(),
        title: "Detil ${LeaveVars.title}",
        foot: Obx(
          () => c.loading.value
              ? const SizedBox()
              : ButtonBackOrSubmitForm(
                  isSubmitDisabled: c.details[LeaveVars.status] != 'PENDING',
                  isBackDisabled: !['PENDING', 'APPROVED']
                      .contains(c.details[LeaveVars.status]),
                  onSubmit: c.onEdit,
                  onBack: c.onOpenCancelFormBottomSheet,
                  textSubmit: 'Ubah',
                  textBack: 'Batalkan',
                  isBackLoading: c.loadingCancel.value,
                ),
        ),
        child: Obx(() {
          final kEmployeeCode = c.employeeDetails[LeaveVars.employeeCode];
          final kEmployeeName = c.employeeDetails[LeaveVars.employeeName];
          final kStatus = c.details[LeaveVars.status];

          final kLeaveId = (c.details['leave'] ?? {})['name'];

          final kDesc = c.details[LeaveVars.description];
          final kComment = c.details[LeaveVars.status] == 'CANCELLED'
              ? c.details[LeaveVars.cancellationReason]
              : (c.details['approvals'] ?? []).isNotEmpty
                  ? (c.details['approvals'] as List)[0][LeaveVars.comment]
                  : c.details[LeaveVars.comment];

          return LeaveDetails(
              isLoading: c.loading.value,
              employeeCode: kEmployeeCode,
              employeeName: kEmployeeName,
              leaveId: kLeaveId,
              countDate: c.details['actualTotalDays'].toString(),
              dates: (c.details['details'] ?? [])
                  .map<String>((e) => e['date'].toString())
                  .toList(),
              description: kDesc,
              status: kStatus,
              comment: kComment,
              fileImage: c.details['file'] == null
                  ? null
                  : InputFilesModel(
                      label:
                          "${c.details['file']['originalName']}.${c.details['file']['extension']}",
                      url: c.details['file']['pathUrl'],
                      value: c.details['file']['id']),
              approvers:
                  (c.details['approvals'] ?? []).map<CardApproverModel>((e) {
                final emp = e['employee'] ?? {};
                final pos = emp['jabatan']?['jabatan_nama'];
                return CardApproverModel(
                  name: emp[LeaveVars.employeeName] ?? 'Nama Kosong',
                  position: pos ?? 'Posisi Kosong',
                  status: CardApproverModel.setStatus(e['status'] ?? ''),
                  description: e[LeaveVars.comment] ?? '',
                  imageUrl: emp?['filePhoto']?['pathUrl'],
                );
              }).toList());
        }));
  }
}

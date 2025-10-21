import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/approval_details/dispensation_approval_detail_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/widgets/dispensation_details.dart';

class DispensationApprovalDetailScreen extends StatelessWidget {
  const DispensationApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DispensationApprovalDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${DispensationVars.title}",
      foot: Obx(
        () {
          final isCancelled =
              c.DispensationDetails[DispensationVars.status] == 'CANCELLED';
          return c.loading.value || c.isConfirmed.value
              ? const SizedBox()
              : ButtonBackOrSubmitForm(
                  onSubmit: () =>
                      c.onOpenForm(DispensationApprovalStatus.approved),
                  onBack: () =>
                      c.onOpenForm(DispensationApprovalStatus.rejected),
                  textSubmit: 'Disetujui',
                  textBack: 'Ditolak',
                  isBackDisabled: isCancelled || !c.isApproveable.value,
                  isSubmitDisabled: isCancelled || !c.isApproveable.value,
                );
        },
      ),
      child: Obx(
        () {
          final kType = (c.DispensationDetails['dispensation'] ?? {})['type'];
          final kStartHours =
              c.DispensationDetails[DispensationVars.startHour] != null
                  ? parseTimeOfDay(
                      c.DispensationDetails[DispensationVars.startHour])
                  : null;
          final kEndHours = c.DispensationDetails[DispensationVars.endHour] !=
                  null
              ? parseTimeOfDay(c.DispensationDetails[DispensationVars.endHour])
              : null;

          final isDayType = kType == 'Harian';
          final kStartDate = c.DispensationDetails[DispensationVars.startDate];
          final kEndDate = c.DispensationDetails[DispensationVars.endDate];

          final kTotalHours = isDayType
              ? kStartDate != null && kEndDate != null
                  ? '${(DateTime.parse(kEndDate).difference(DateTime.parse(kStartDate)).inDays + 1).toString()} Hari'
                  : '0 Hari'
              : kStartHours == null || kEndHours == null
                  ? '0 Jam 0 Menit'
                  : calculateTimeDifference(kStartHours, kEndHours);

          return DispensationDetails(
              isLoading: c.loading.value,
              employeeCode: c.employeeDetails[DispensationVars.employeeCode],
              employeeName: c.employeeDetails[DispensationVars.employeeName],
              divisionName: (c.employeeDetails['divisi'] ?? {})['name'] ?? '-',
              subDivisionName:
                  (c.employeeDetails['subDivisi'] ?? {})['name'] ?? '-',
              dispensationId:
                  (c.DispensationDetails['dispensation'] ?? {})['name'] ?? '-',
              date: c.DispensationDetails['date'],
              countHour: kTotalHours,
              description: c.DispensationDetails[DispensationVars.description],
              comment: c.DispensationDetails[DispensationVars.status] ==
                      'CANCELLED'
                  ? c.DispensationDetails[DispensationVars.cancellationReason]
                  : c.details[DispensationVars.comment],
              status: c.DispensationDetails[DispensationVars.status],
              startDate: kStartDate,
              endDate: kEndDate,
              startHour: c.DispensationDetails[DispensationVars.startHour],
              endHour: c.DispensationDetails[DispensationVars.endHour],
              type: kType,
              approvers: (c.DispensationDetails['approvals'] ?? [])
                  .map<CardApproverModel>((e) {
                final emp = e['employee'] ?? {};
                final pos = emp?['jabatan']?['jabatan_nama'];
                return CardApproverModel(
                  name: emp['pegawaiNama'] ?? 'Nama Kosong',
                  position: pos ?? 'Posisi Kosong',
                  status: CardApproverModel.setStatus(e['status'] ?? ''),
                  description: e[DispensationVars.comment] ?? '',
                  imageUrl: emp?['filePhoto']?['pathUrl'],
                );
              }).toList());
        },
      ),
    );
  }
}

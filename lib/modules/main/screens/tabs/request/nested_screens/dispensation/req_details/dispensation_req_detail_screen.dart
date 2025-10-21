import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/req_details/dispensation_req_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/widgets/dispensation_details.dart';

class DispensationReqDetailScreen extends StatelessWidget {
  const DispensationReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DispensationReqDetailController());

    return ScaffoldTransaction(
        onRefresh: () async => await c.getDetails(),
        title: "Detil ${DispensationVars.title}",
        foot: Obx(
          () => c.loading.value
              ? const SizedBox()
              : ButtonBackOrSubmitForm(
                  isSubmitDisabled:
                      c.details[DispensationVars.status] != 'PENDING',
                  isBackDisabled: !['PENDING', 'APPROVED']
                      .contains(c.details[DispensationVars.status]),
                  onSubmit: c.onEdit,
                  onBack: c.onOpenCancelFormBottomSheet,

                  textSubmit: 'Ubah',
                  textBack: 'Batalkan',
                  isBackLoading: false, // TODO:: add state loading
                ),
        ),
        child: Obx(() {
          final kStartHours = c.details[DispensationVars.startHour] != null
              ? parseTimeOfDay(c.details[DispensationVars.startHour])
              : null;
          final kEndHours = c.details[DispensationVars.endHour] != null
              ? parseTimeOfDay(c.details[DispensationVars.endHour])
              : null;
          final kEmployeeCode =
              c.employeeDetails[DispensationVars.employeeCode];
          final kEmployeeName =
              c.employeeDetails[DispensationVars.employeeName];
          final kStatus = c.details[DispensationVars.status];

          final kDispensationId = (c.details['dispensation'] ?? {})['name'];
          final kType = (c.details['dispensation'] ?? {})['type'];
          final kDate = c.details[DispensationVars.date];

          final kDesc = c.details[DispensationVars.description];
          final kComment = kStatus == 'CANCELLED'
              ? c.details[DispensationVars.cancellationReason]
              : c.details[DispensationVars.comment];
          final isDayType = kType == 'Harian';
          final kStartDate = c.details[DispensationVars.startDate];
          final kEndDate = c.details[DispensationVars.endDate];

          final kTotalHours = isDayType
              ? kStartDate != null && kEndDate != null
                  ? '${(DateTime.parse(kEndDate).difference(DateTime.parse(kStartDate)).inDays + 1).toString()} Hari'
                  : '0 Hari'
              : kStartHours == null || kEndHours == null
                  ? '0 Jam 0 Menit'
                  : calculateTimeDifference(kStartHours, kEndHours);

          return DispensationDetails(
              isLoading: c.loading.value,
              employeeCode: kEmployeeCode,
              employeeName: kEmployeeName,
              dispensationId: kDispensationId,
              date: kDate,
              countHour: kTotalHours,
              description: kDesc,
              status: kStatus,
              comment: kComment,
              startHour: c.details[DispensationVars.startHour],
              endHour: c.details[DispensationVars.endHour],
              startDate: kStartDate,
              endDate: kEndDate,
              type: kType,
              approvers:
                  (c.details['approvals'] ?? []).map<CardApproverModel>((e) {
                final emp = e['employee'] ?? {};
                final pos = emp['jabatan']?['jabatan_nama'];
                return CardApproverModel(
                  name: emp[DispensationVars.employeeName] ?? 'Nama Kosong',
                  position: pos ?? 'Posisi Kosong',
                  status: CardApproverModel.setStatus(e['status'] ?? ''),
                  description: e[DispensationVars.comment] ?? '',
                  imageUrl: emp?['filePhoto']?['pathUrl'],
                );
              }).toList());
        }));
  }
}

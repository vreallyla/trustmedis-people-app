import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/approval_details/shift_switch_approval_detail_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/widgets/shift_switch_details.dart';

class ShiftSwitchApprovalDetailScreen extends StatelessWidget {
  const ShiftSwitchApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ShiftSwitchApprovalDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${ShiftSwitchVars.title}",
      foot: Obx(() {
        final isCancelled =
            c.shiftSwitchDetails[ShiftSwitchVars.status] == 'CANCELLED';

        return c.loading.value || c.isConfirmed.value
            ? const SizedBox()
            : ButtonBackOrSubmitForm(
                onSubmit: () =>
                    c.onOpenForm(ShiftSwitchApprovalStatus.approved),
                onBack: () => c.onOpenForm(ShiftSwitchApprovalStatus.rejected),
                textSubmit: 'Disetujui',
                textBack: 'Ditolak',
                isBackDisabled: isCancelled || !c.isApproveable.value,
                isSubmitDisabled: isCancelled || !c.isApproveable.value,
              );
      }),
      child: Obx(
        () {
          final kEmployeeCode = c.employeeDetails[ShiftSwitchVars.employeeCode];
          final kEmployeeName = c.employeeDetails[ShiftSwitchVars.employeeName];

          final kDivision = c.employeeDetails['divisi']?['name'];
          final kSubDivision = c.employeeDetails['subDivisi']?['name'];
          final kStatus = c.shiftSwitchDetails[ShiftSwitchVars.status];

          final kComment = kStatus == 'CANCELLED'
              ? c.shiftSwitchDetails[ShiftSwitchVars.cancellationReason]
              : c.details[ShiftSwitchVars.comment];
          final kAlasanTukar =
              c.shiftSwitchDetails[ShiftSwitchVars.alasanTukar];

          final kPegawaiIdKepada =
              c.shiftSwitchDetails['pegawaiPenerima']?['pegawaiNama'];
          final kShiftIdAwal = c.shiftSwitchDetails['shiftAwal']?['nama'];
          final kShiftIdAkhir = c.shiftSwitchDetails['shiftAkhir']?['nama'];
          final kTanggalTukar =
              c.shiftSwitchDetails[ShiftSwitchVars.tanggalTukar];

          return ShiftSwitchDetails(
            isLoading: c.loading.value,
            employeeCode: kEmployeeCode,
            employeeName: kEmployeeName,
            divisionName: kDivision,
            subDivisionName: kSubDivision,
            status: kStatus,
            comment: kComment,
            shiftIdAwal: kShiftIdAwal,
            shiftIdAkhir: kShiftIdAkhir,
            pegawaiIdKepada: kPegawaiIdKepada,
            tanggalTukar: kTanggalTukar is String
                ? getCurrentDate(date: DateTime.parse(kTanggalTukar))
                : null,
            alasanTukar: kAlasanTukar,
            approvers: (c.shiftSwitchDetails['approvals'] ?? [])
                .map<CardApproverModel>((e) {
              final emp = e['pegawai'] ?? {};
              final pos = emp?['jabatan']?['jabatan_nama'];
              return CardApproverModel(
                name: emp['pegawaiNama'] ?? 'Nama Kosong',
                position: pos ?? 'Posisi Kosong',
                status: CardApproverModel.setStatus(e['status'] ?? ''),
                description: e[ShiftSwitchVars.comment] ?? '',
                imageUrl: emp?['filePhoto']?['pathUrl'],
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

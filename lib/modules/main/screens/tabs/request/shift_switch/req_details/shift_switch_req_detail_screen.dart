import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/req_details/shift_switch_req_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/widgets/shift_switch_details.dart';

class ShiftSwitchReqDetailScreen extends StatelessWidget {
  const ShiftSwitchReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ShiftSwitchReqDetailController());

    return ScaffoldTransaction(
      onEditPressed:
          c.details[ShiftSwitchVars.status] == 'PENDING' ? c.onEdit : null,
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${ShiftSwitchVars.title}",
      foot: Obx(
        () => c.loading.value
            ? const SizedBox()
            : ButtonBackOrSubmitForm(
                isSubmitDisabled:
                    c.details[ShiftSwitchVars.status] != 'PENDING',
                isBackDisabled: !['PENDING', 'APPROVED']
                    .contains(c.details[ShiftSwitchVars.status]),
                onSubmit: c.onEdit,
                onBack: c.onOpenCancelFormBottomSheet,
                textSubmit: 'Ubah',
                textBack: 'Batalkan',
                isBackLoading: c.loadingCancel.value,
              ),
      ),
      child: Obx(
        () {
          final kEmployeeCode = c.employeeDetails[ShiftSwitchVars.employeeCode];
          final kEmployeeName = c.employeeDetails[ShiftSwitchVars.employeeName];

          final kDivision = c.employeeDetails['divisi']?['name'];
          final kSubDivision = c.employeeDetails['subDivisi']?['name'];
          final kStatus = c.details[ShiftSwitchVars.status];

          final kComment = kStatus == 'CANCELLED'
              ? c.details[ShiftSwitchVars.cancellationReason]
              : c.details[ShiftSwitchVars.comment];
          final kAlasanTukar = c.details[ShiftSwitchVars.alasanTukar];

          final kPegawaiIdKepada = c.details['pegawaiPenerima']?['pegawaiNama'];
          final kShiftIdAwal = c.details['shiftAwal']?['nama'];
          final kShiftIdAkhir = c.details['shiftAkhir']?['nama'];
          final kTanggalTukar = c.details[ShiftSwitchVars.tanggalTukar];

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
              approvers:
                  (c.details['approvals'] ?? []).map<CardApproverModel>((e) {
                final emp = e['pegawai'] ?? {};
                final pos = emp['jabatan']?['jabatan_nama'];
                return CardApproverModel(
                  name: emp['pegawaiNama'] ?? 'Nama Kosong',
                  position: pos ?? 'Posisi Kosong',
                  status: CardApproverModel.setStatus(e['status'] ?? ''),
                  description: e[ShiftSwitchVars.comment] ?? '',
                  imageUrl: emp?['filePhoto']?['pathUrl'],
                );
              }).toList());
        },
      ),
    );
  }
}

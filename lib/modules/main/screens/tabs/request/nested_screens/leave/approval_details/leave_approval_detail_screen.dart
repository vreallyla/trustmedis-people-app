import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_details.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files_model.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/approval_details/leave_approval_detail_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/widgets/leave_details.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class LeaveApprovalDetailScreen extends StatelessWidget {
  const LeaveApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(LeaveApprovalDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${LeaveVars.title}",
      foot: Obx(() {
        final isCancelled = c.LeaveDetails[LeaveVars.status] == 'CANCELLED';

        return c.loading.value || c.isConfirmed.value
            ? const SizedBox()
            : ButtonBackOrSubmitForm(
                onSubmit: () => c.onOpenForm(LeaveApprovalStatus.approved),
                onBack: () => c.onOpenForm(LeaveApprovalStatus.rejected),
                textSubmit: 'Disetujui',
                textBack: 'Ditolak',
                isBackDisabled: isCancelled || !c.isApproveable.value,
                isSubmitDisabled: isCancelled || !c.isApproveable.value,
              );
      }),
      child: Obx(
        () {
          final isCancelled = c.LeaveDetails[LeaveVars.status] == 'CANCELLED';

          return LeaveDetails(
            isLoading: c.loading.value,
            employeeCode: c.employeeDetails[LeaveVars.employeeCode],
            employeeName: c.employeeDetails[LeaveVars.employeeName],
            divisionName: (c.employeeDetails['divisi'] ?? {})['name'] ?? '-',
            subDivisionName:
                (c.employeeDetails['subDivisi'] ?? {})['name'] ?? '-',
            leaveId: (c.LeaveDetails['leave'] ?? {})['name'],
            dates: (c.LeaveDetails['details'] ?? [])
                .map<String>((e) => e['date'].toString())
                .toList(),
            countDate: c.LeaveDetails['actualTotalDays'].toString(),
            description: c.LeaveDetails[LeaveVars.description],
            comment: isCancelled
                ? c.LeaveDetails[LeaveVars.cancellationReason]
                : c.details[LeaveVars.comment],
            status: c.LeaveDetails[LeaveVars.status],
            fileImage: c.LeaveDetails['file'] == null
                ? null
                : InputFilesModel(
                    label:
                        "${c.LeaveDetails['file']['originalName']}.${c.LeaveDetails['file']['extension']}",
                    url: c.LeaveDetails['file']['pathUrl'],
                    value: c.LeaveDetails['file']['id'],
                  ),
            approvers:
                (c.LeaveDetails['approvals'] ?? []).map<CardApproverModel>((e) {
              final emp = e['employee'] ?? {};
              final pos = emp?['jabatan']?['jabatan_nama'];
              return CardApproverModel(
                name: emp['pegawaiNama'] ?? 'Nama Kosong',
                position: pos ?? 'Posisi Kosong',
                status: CardApproverModel.setStatus(e['status'] ?? ''),
                description: e[LeaveVars.comment] ?? '',
                imageUrl: emp?['filePhoto']?['pathUrl'],
              );
            }).toList(),
            cardOthers: [
              if (!isCancelled)
                CardWithHead(
                  titleBgGradients: headVariantGreen,
                  title: 'Pilih Pegawai Pengganti',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // START: OVERTIME TYPE INPUT COMBOBOX
                      if (!c.isConfirmed.value)
                        InputComboBox(
                          label: LeaveLabel.employeeId,
                          isSmall: true,
                          withoutEnterSpace: true,
                          name: LeaveVars.employeeId,
                          placeholder: 'Pilih Pegawai',
                          formHelpers: c.formHelpers,
                          values: c.formHelpers
                              .getComboBoxValues(LeaveVars.employeeId),
                          onFilter: (q, __) async {
                            return ComboBoxModel.parseFromMap(
                                valueKey: 'id',
                                labelKey: 'pegawaiNama',
                                data: await c.fetchEmployees(q));
                          },
                        ),
                      if (!c.isConfirmed.value)
                        MSpacingSide(
                          bottomLevel: SpacingLevel.l0_5,
                          child: MText(
                            text: 'Optional',
                            level: MTextLevel.md,
                            color: MColors.grey.l6,
                          ),
                        ),
                      if (c.isConfirmed.value)
                        CardRowDetail(
                          withDivider: false,
                          label: LeaveLabel.employeeId,
                          value: (c.LeaveDetails['responsibleEmployee'] ??
                                  {})['pegawaiNama'] ??
                              '-',
                        ),

                      // END: OVERTIME TYPE INPUT COMBOBOX
                    ],
                  ),
                )
            ],
          );
        },
      ),
    );
  }
}

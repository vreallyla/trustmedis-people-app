import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_round_with_opts.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_approver_statuses.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_attendance.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_details.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/overtime_request_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/widgets/overtime_comment_bottom_sheet.dart';

class OvertimeReqDetails extends StatelessWidget {
  const OvertimeReqDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<OvertimeReqDetailController>();

    return Obx(() {
      final String startHours = c.details[OvertimeVars.startHour] is String
          ? c.details[OvertimeVars.startHour].split(":").sublist(0, 2).join(':')
          : '';
      final String endHours = c.details[OvertimeVars.endHour] is String
          ? c.details[OvertimeVars.endHour].split(":").sublist(0, 2).join(':')
          : '';

      final now = DateTime.now();
      final now0 = DateTime(now.year, now.month, now.day);

      final DateTime? startDate = c.details[OvertimeVars.dateStart] is String
          ? DateTime.parse(c.details[OvertimeVars.dateStart]!)
          : null;
      final DateTime? endDate = c.details[OvertimeVars.dateEnd] is String
          ? DateTime.parse(c.details[OvertimeVars.dateEnd]!)
          : null;

      final bool alreadyCheckIn = c.details[OvertimeVars.checkin] != null;
      final bool alreadyCheckOut = c.details[OvertimeVars.checkout] != null;

      final bool inTimeToCheckInNCheckOut = !alreadyCheckIn && startDate != null
          ? DateTime(startDate.year, startDate.month, startDate.day) == now0
          : alreadyCheckIn &&
              !alreadyCheckOut &&
              endDate != null &&
              DateTime(endDate.year, endDate.month, endDate.day) == now0;

      return Skeletonizer(
        enabled: c.loading.value,
        child: Column(
          children: [
            if (c.loading.value || c.approvalDetails.length > 1) ...[
              CardApproverStatuses(
                approvers: c.approvalDetails
                    .map((e) => CardApproverModel(
                          description: e['comment'],
                          imageUrl: e['employee']?['filePhoto']?['pathUrl'],
                          name: (e['employee']?['pegawaiNama']) ?? 'Loading...',
                          position: (e['employee']?['jabatan']
                                  ?['jabatan_nama']) ??
                              'Loading',
                          status: e['status'] == 'APPROVED'
                              ? CardApproverStatus.approved
                              : e['status'] == 'REJECTED'
                                  ? CardApproverStatus.rejected
                                  : CardApproverStatus.pending,
                        ))
                    .toList(),
                isLoading: c.loading.value,
              ),
              MSpacingGap(
                level: SpacingLevel.l2,
              ),
            ],

            CardAttendance(
              title: 'Kehadiran ${OvertimeVars.title}',
              isDisabled: c.details[OvertimeVars.status] is! String ||
                  c.details[OvertimeVars.status] != 'APPROVED' ||
                  (alreadyCheckIn && alreadyCheckOut),
              checkInTime: c.details[OvertimeVars.checkin] != null
                  ? getCurrentTime(
                      date: DateTime.parse(
                              c.details[OvertimeVars.checkin].toString())
                          .toLocal())
                  : null,
              checkOutTime: c.details[OvertimeVars.checkout] != null
                  ? getCurrentTime(
                      date: DateTime.parse(
                              c.details[OvertimeVars.checkout].toString())
                          .toLocal())
                  : null,
              onTap: () {
                if (!inTimeToCheckInNCheckOut) {
                  return c.dialogC.add(DialogMessageModel(
                    message:
                        'Absensi hanya dapat dilakukan pada tanggal lembur yang disetujui',
                    title: 'Absensi Gagal',
                    iconSvgPath: Assets.dialogRemove,
                    typeMsg: DialogMessageType.error,
                    buttonChild: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        MText(
                          text: 'Coba Lagi',
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ));
                }
                c.onCheckIn();
              },
            ),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l3,
            ),

            // DATA DETAILS
            CardWithHead(
              titleBgGradients: headVariantBlue,
              title: "Jam Masuk: $startHours - $endHours",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // STATUS
                  InkWell(
                    onTap: () {
                      final status = c.details[OvertimeVars.status];

                      final bool isPending =
                          DataListWithDateAndCategoryFilterVars.getStatusQuery(
                                  DataListWithDateAndCategoryFilterVars
                                      .statusRowPending) ==
                              status;

                      if (isPending || c.approvalDetails.length > 1) return;

                      Get.bottomSheet(
                        OvertimeCommentBottomSheet(
                          status:
                              DataListWithDateAndCategoryFilterVars.getLabel(
                            status ?? '',
                          ),
                          comment: status == 'CANCELLED'
                              ? c.details[OvertimeVars.cancellationReason]
                              : (c.approvalDetails)[0]?['comment'],
                        ),
                        isScrollControlled: true,
                      );
                    },
                    child: CardRowDetail(
                      label: OvertimeLabel.status,
                      child: SizedBox(
                        width: 112,
                        child: BadgeRoundWithOpts(
                          statusOpts:
                              DataListWithDateAndCategoryFilterVars.statusOpts,
                          statusValue: DataListWithDateAndCategoryFilterVars
                              .getStatusLabel(
                            c.details[OvertimeVars.status],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ID KARYAWAN
                  CardRowDetail(
                    label: OvertimeLabel.employeeCode,
                    value: c.employeeDetails[OvertimeVars.employeeCode],
                  ),

                  // NAMA KARYAWAN
                  CardRowDetail(
                    label: OvertimeLabel.employeeName,
                    value: c.employeeDetails[OvertimeVars.employeeName],
                  ),

                  // DIVISI
                  CardRowDetail(
                    label: OvertimeLabel.divisionName,
                    value: (c.employeeDetails['divisi'] ?? {})['name'] ?? '-',
                  ),

                  // SUB DIVISI
                  CardRowDetail(
                    label: OvertimeLabel.subDivisionName,
                    value:
                        (c.employeeDetails['subDivisi'] ?? {})['name'] ?? '-',
                  ),

                  // JENIS
                  CardRowDetail(
                    label: OvertimeLabel.overtimeId,
                    value: c.overtimeDetails['name'],
                  ),

                  // LOCATION
                  CardRowDetail(
                    label: OvertimeLabel.location,
                    value: c.details[OvertimeVars.location] is bool
                        ? OvertimeVars().locationParseToLabel(
                            c.details[OvertimeVars.location])
                        : null,
                  ),

                  // DATE
                  CardRowDetail(
                    label: "${OvertimeLabel.date} Awal",
                    value: c.details[OvertimeVars.dateStart] is String
                        ? getCurrentDate(
                            date: DateTime.parse(
                                c.details[OvertimeVars.dateStart]!))
                        : '-',
                  ),

                  // DATE
                  CardRowDetail(
                    label: "${OvertimeLabel.date} Akhir",
                    value: c.details[OvertimeVars.dateEnd] is String
                        ? getCurrentDate(
                            date: DateTime.parse(
                                c.details[OvertimeVars.dateEnd]!))
                        : '-',
                  ),

                  // TOTAL JAM
                  CardRowDetail(
                    label: OvertimeLabel.minuteTotal,
                    value:
                        '${((c.details[OvertimeVars.minuteTotal] ?? 0) / 60).floor()} Jam',
                  ),

                  // DESKRIPSI
                  CardRowDetail(
                    label: OvertimeLabel.description,
                    value: c.details[OvertimeVars.description] ?? '-',
                  ),

                  // TARGET
                  CardRowDetail(
                    label: OvertimeLabel.target,
                    value: c.details[OvertimeVars.target] ?? '-',
                    withDivider: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_round_with_opts.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_approver_statuses.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_details.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/approval_details/overtime_approval_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/widgets/overtime_comment_bottom_sheet.dart';

class OvertimeApprovalDetails extends StatelessWidget {
  const OvertimeApprovalDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<OvertimeApprovalDetailController>();

    return Obx(() {
      final String timeStart = c.details[OvertimeVars.startHour] is String
          ? c.details[OvertimeVars.startHour].split(":").sublist(0, 2).join(':')
          : '';
      final String timeEnd = c.details[OvertimeVars.endHour] is String
          ? c.details[OvertimeVars.endHour].split(":").sublist(0, 2).join(':')
          : '';

      /// Calculates the total hours between the start and end times.
      /// Updates the total hours in the form.
      String calcHoursTotal() {
        // Get the start and end dates from the form
        final DateTime? dateStartRef =
            c.details[OvertimeVars.dateStart] is String
                ? DateTime.parse(c.details[OvertimeVars.dateStart]!)
                : null;
        final DateTime? dateEndRef = c.details[OvertimeVars.dateEnd] is String
            ? DateTime.parse(c.details[OvertimeVars.dateEnd]!)
            : null;
        final DateTime? dateStart = dateStartRef != null
            ? DateTime(dateStartRef.year, dateStartRef.month, dateStartRef.day)
            : null;
        final DateTime? dateEnd = dateEndRef != null
            ? DateTime(dateEndRef.year, dateEndRef.month, dateEndRef.day)
            : null;

        // Get the start and end times from the form
        final TimeOfDay? startTime = c.details[OvertimeVars.startHour] is String
            ? parseTimeOfDay(c.details[OvertimeVars.startHour])
            : null;
        final TimeOfDay? endTime = c.details[OvertimeVars.endHour] is String
            ? parseTimeOfDay(c.details[OvertimeVars.endHour])
            : null;

        // If either start time or end time is null, set total hours to '0 Jam'
        if (startTime == null || endTime == null) {
          return '0 Jam';
        }

        // If start and end dates are not null and not equal, add 24 hours for each day difference
        if (dateStart != null &&
            dateEnd != null &&
            !isDateEqual(dateStart, dateEnd)) {
          final int dayDifference = dateEnd.difference(dateStart).inDays - 1;

          final double dayStartTotalHours = calculateHourDifference(
              startTime, const TimeOfDay(hour: 24, minute: 0));
          final double dayEndTotalHours = calculateHourDifference(
              const TimeOfDay(hour: 0, minute: 0), endTime);
          final int totalHours =
              (dayStartTotalHours + dayEndTotalHours).round();

          return '${totalHours + (dayDifference * 24)} Jam';
        } else {
          // Calculate the total hours and update the form
          final int totalHours =
              calculateRoundedHourDifference(startTime, endTime);

          return '$totalHours Jam';
        }
      }

      return Skeletonizer(
        enabled: c.loading.value,
        child: Column(
          children: [
            if (c.loading.value || c.approvalDetails.length > 1) ...[
              CardApproverStatuses(
                approvers: [...c.approvalDetails]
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
            // DATA DETAILS
            CardWithHead(
              titleBgGradients: headVariantBlue,
              title: "Jam Masuk: $timeStart - $timeEnd",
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

                  // DIVISION
                  CardRowDetail(
                    label: OvertimeLabel.divisionName,
                    value: (c.employeeDetails['divisi'] ?? {})['name'] ?? '-',
                  ),

                  // SUB DIVISION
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
                    value: calcHoursTotal(),
                  ),

                  // DESKRIPSI
                  CardRowDetail(
                    label: OvertimeLabel.description,
                    value: c.details[OvertimeVars.description] ?? '-',
                  ),

                  // TARGET
                  CardRowDetail(
                    withDivider: false,
                    label: OvertimeLabel.target,
                    value: c.details[OvertimeVars.target] ?? '-',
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

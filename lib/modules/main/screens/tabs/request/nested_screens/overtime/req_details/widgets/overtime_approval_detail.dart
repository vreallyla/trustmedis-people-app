import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/badge/badge_round_with_opts.dart';
import 'package:simfonia_hcis/common/widgets/cards/card_attendance.dart';
import 'package:simfonia_hcis/common/widgets/cards/card_with_head.dart';
import 'package:simfonia_hcis/common/widgets/cards/card_row_details.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/overtime/req_details/overtime_approval_detail_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:simfonia_hcis/common/utils/datetime_helpers.dart';

class OvertimeReqDetails extends StatelessWidget {
  const OvertimeReqDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<OvertimeReqDetailController>();

    return Obx(() {
      final String startDate = c.details[OvertimeVars.startHour] is String
          ? c.details[OvertimeVars.startHour].split(":").sublist(0, 2).join(':')
          : '';
      final String endDate = c.details[OvertimeVars.endHour] is String
          ? c.details[OvertimeVars.endHour].split(":").sublist(0, 2).join(':')
          : '';

      return Skeletonizer(
        enabled: c.loading.value,
        child: Column(
          children: [
            CardAttendance(
              title: 'Kehadiran ${OvertimeVars.title}',
              isDisabled: c.details[OvertimeVars.status] is! String ||
                  c.details[OvertimeVars.status] != 'APPROVED' ||
                  (c.details[OvertimeVars.checkin] != null &&
                      c.details[OvertimeVars.checkout] != null),
              checkInTime: c.details[OvertimeVars.checkin],
              checkOutTime: c.details[OvertimeVars.checkout],
              onTap: c.onCheckIn,
            ),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l3,
            ),

            // DATA DETAILS
            CardWithHead(
              titleBgGradients: headVariantTosca,
              title: "Jam Masuk: $startDate - $endDate",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // STATUS
                  CardRowDetail(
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

                  // JENIS
                  CardRowDetail(
                    label: OvertimeLabel.overtimeId,
                    value: c.overtimeDetails['name'],
                  ),

                  // DATE
                  CardRowDetail(
                    label: OvertimeLabel.date,
                    value: c.details[OvertimeVars.date] is String
                        ? getCurrentDate(
                            date: DateTime.parse(c.details[OvertimeVars.date]!))
                        : '-',
                  ),

                  // TOTAL JAM
                  CardRowDetail(
                    label: OvertimeLabel.minuteTotal,
                    value: ((c.details[OvertimeVars.minuteTotal] ?? 0) / 60)
                        .floor()
                        .toString(),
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

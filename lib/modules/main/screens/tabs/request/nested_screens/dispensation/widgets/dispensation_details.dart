import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_round_with_opts.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_comment_approver.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_approver_statuses.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_details.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DispensationDetails extends StatelessWidget {
  const DispensationDetails({
    super.key,
    this.isLoading = true,
    this.employeeCode,
    this.employeeName,
    this.status,
    this.comment,
    this.dispensationId,
    this.date,
    this.type,
    this.endHour,
    this.startHour,
    this.description,
    this.countHour,
    this.divisionName,
    this.subDivisionName,
    this.endDate,
    this.startDate,
    this.approvers = const [],
  });

  final bool isLoading;
  final String? employeeCode;
  final String? employeeName;
  final String? dispensationId;
  final String? date;
  final String? type;
  final String? endHour;
  final String? startHour;
  final String? endDate;
  final String? startDate;
  final String? description;
  final String? countHour;
  final String? divisionName;
  final String? subDivisionName;
  final String? status;
  final String? comment;
  final List<CardApproverModel> approvers;

  @override
  Widget build(BuildContext context) {
    final String checkIn = startHour is String
        ? startHour!.split(":").sublist(0, 2).join(':')
        : '--:--';
    final String checkOut = endHour is String
        ? endHour!.split(":").sublist(0, 2).join(':')
        : '--:--';

    final isDayType = type == 'Harian';

    return Skeletonizer(
      enabled: isLoading,
      child: Column(
        children: [
          if (isLoading || approvers.length > 1) ...[
            CardApproverStatuses(
              approvers: approvers,
              isLoading: isLoading,
            ),
            MSpacingGap(
              level: SpacingLevel.l2,
            ),
          ],

          // DATA DETAILS
          CardWithHead(
            titleBgGradients: headVariantBlue,
            title: 'Detil Pengajuan',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // STATUS
                CardRowDetail(
                  label: DispensationLabel.status,
                  child: InkWell(
                    onTap: () {
                      final bool isPending =
                          DataListWithDateAndCategoryFilterVars.getStatusQuery(
                                  DataListWithDateAndCategoryFilterVars
                                      .statusRowPending) ==
                              status;
                      final bool isCanceled =
                          DataListWithDateAndCategoryFilterVars.getStatusQuery(
                                  DataListWithDateAndCategoryFilterVars
                                      .statusRowCancel) ==
                              status;

                      if (isPending || (approvers.length > 1 && !isCanceled)) {
                        return;
                      }

                      Get.bottomSheet(
                        BottomSheetCommentApprover(
                          status:
                              DataListWithDateAndCategoryFilterVars.getLabel(
                            status ?? '',
                          ),
                          comment: comment,
                        ),
                        isScrollControlled: true,
                      );
                    },
                    child: SizedBox(
                      width: 112,
                      child: BadgeRoundWithOpts(
                        statusOpts:
                            DataListWithDateAndCategoryFilterVars.statusOpts,
                        statusValue: DataListWithDateAndCategoryFilterVars
                            .getStatusLabel(
                          status,
                        ),
                      ),
                    ),
                  ),
                ),

                // ID KARYAWAN
                CardRowDetail(
                  label: DispensationLabel.employeeCode,
                  value: employeeCode ?? '-',
                ),

                // NAMA KARYAWAN
                CardRowDetail(
                  label: DispensationLabel.employeeName,
                  value: employeeName ?? '-',
                ),

                // NAMA DIVISI
                if (divisionName != null)
                  CardRowDetail(
                    label: DispensationLabel.divisionName,
                    value: divisionName ?? '-',
                  ),

                // NAMA SUB DIVISI
                if (subDivisionName != null)
                  CardRowDetail(
                    label: DispensationLabel.subDivisionName,
                    value: subDivisionName ?? '-',
                  ),

                // JENIS
                CardRowDetail(
                  label: DispensationLabel.dispensationId,
                  value: dispensationId ?? '-',
                ),

                // DATE START
                if (isDayType)
                  CardRowDetail(
                    label: DispensationLabel.startDate,
                    value: startDate is String
                        ? getCurrentDate(date: DateTime.parse(startDate!))
                        : '-',
                  ),
                // DATE END
                if (isDayType)
                  CardRowDetail(
                    label: DispensationLabel.endDate,
                    value: endDate is String
                        ? getCurrentDate(date: DateTime.parse(endDate!))
                        : '-',
                  ),

                // DATE IN
                if (!isDayType)
                  CardRowDetail(
                    label: DispensationLabel.date,
                    value: date is String
                        ? getCurrentDate(date: DateTime.parse(date!))
                        : '-',
                  ),

                // TIME IN
                if (!isDayType)
                  CardRowDetail(
                    label: DispensationLabel.startHour,
                    value: checkIn,
                  ),

                // TIME OUT
                if (!isDayType)
                  CardRowDetail(
                    label: DispensationLabel.endHour,
                    value: checkOut,
                  ),

                // TOTAL HOURS
                CardRowDetail(
                  label: DispensationLabel.countHour,
                  value: (countHour ?? '0 Jam'),
                ),

                // DESKRIPSI
                CardRowDetail(
                  withDivider: false,
                  label: DispensationLabel.description,
                  value: (description ?? '-'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

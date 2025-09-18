import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_round_with_opts.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_detail_with_multiple_cols.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_details.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_row_detail_with_multiple_cols_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/widgets/forgot_overtime_comment_bottom_sheet.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ForgotOvertimeDetails extends StatelessWidget {
  const ForgotOvertimeDetails({
    super.key,
    this.isLoading = true,
    this.employeeCode,
    this.employeeName,
    this.checkinTime,
    this.checkoutTime,
    this.description,
    this.entryDate,
    this.exitDate,
    this.type,
    this.status,
    this.comment,
    this.division,
    this.subDivision,
  });

  final bool isLoading;
  final String? employeeCode;
  final String? employeeName;
  final String? checkinTime;
  final String? checkoutTime;
  final String? description;
  final String? entryDate;
  final String? exitDate;
  final String? type;
  final String? status;
  final String? comment;
  final String? division;
  final String? subDivision;

  @override
  Widget build(BuildContext context) {
    final String checkIn = checkinTime is String
        ? checkinTime!.split(":").sublist(0, 2).join(':')
        : '--:--';
    final String checkOut = checkoutTime is String
        ? checkoutTime!.split(":").sublist(0, 2).join(':')
        : '--:--';

    return Skeletonizer(
      enabled: isLoading,
      child: Column(
        children: [
          // DATA DETAILS
          CardWithHead(
            titleBgGradients: headVariantBlue,
            title: 'Detil Pengajuan',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // STATUS
                CardRowDetail(
                  label: ForgotOvertimeLabel.status,
                  child: InkWell(
                    onTap: () {
                      final bool isPending =
                          DataListWithDateAndCategoryFilterVars.getStatusQuery(
                                  DataListWithDateAndCategoryFilterVars
                                      .statusRowPending) ==
                              status;

                      if (isPending) return;

                      Get.bottomSheet(
                        ForgotOvertimeCommentBottomSheet(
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
                  label: ForgotOvertimeLabel.employeeCode,
                  value: employeeCode ?? '-',
                ),

                // NAMA KARYAWAN
                CardRowDetail(
                  label: ForgotOvertimeLabel.employeeName,
                  value: employeeName ?? '-',
                ),

                // DIVISION
                if (division != null)
                  CardRowDetail(
                    label: ForgotOvertimeLabel.divisionName,
                    value: division ?? '-',
                  ),

                // SUB DIVISION
                if (subDivision != null)
                  CardRowDetail(
                    label: ForgotOvertimeLabel.subDivisionName,
                    value: subDivision ?? '-',
                  ),

                // JENIS
                CardRowDetail(
                  label: ForgotOvertimeLabel.type,
                  value: type ?? '-',
                ),

                // DATE IN
                CardRowDetail(
                  label: "${ForgotOvertimeLabel.entryDate} Masuk",
                  value: entryDate is String
                      ? getCurrentDate(date: DateTime.parse(entryDate!))
                      : '-',
                ),

                // DATE OUT
                CardRowDetail(
                  label: "${ForgotOvertimeLabel.exitDate} Keluar",
                  value: exitDate is String
                      ? getCurrentDate(date: DateTime.parse(exitDate!))
                      : '-',
                ),

                CardRowDetailWithMultiple(
                  colData: [
                    CardRowDetailWithMultipleColsModel(
                      label: 'Jam Masuk Baru',
                      value: checkIn,
                      valueColor: MColors.secondary.l7,
                    ),
                    CardRowDetailWithMultipleColsModel(
                      label: 'Jam Keluar Baru',
                      value: checkOut,
                      valueColor: MColors.red.l7,
                    ),
                  ],
                ),

                // DESKRIPSI
                CardRowDetail(
                  withDivider: false,
                  label: ForgotOvertimeLabel.description,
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_round_with_opts.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_approver_statuses.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_detail_with_multiple_cols.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_details.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_row_detail_with_multiple_cols_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/widgets/shift_switch_comment_bottom_sheet.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShiftSwitchDetails extends StatelessWidget {
  const ShiftSwitchDetails({
    super.key,
    this.isLoading = true,
    this.employeeCode,
    this.employeeName,
    this.status,
    this.comment,
    this.pegawaiIdKepada,
    this.tanggalTukar,
    this.shiftIdAwal,
    this.shiftIdAkhir,
    this.alasanTukar,
    this.divisionName,
    this.subDivisionName,
    this.approvers = const [],
  });

  final bool isLoading;
  final String? employeeCode;
  final String? employeeName;
  final String? pegawaiIdKepada;
  final String? tanggalTukar;
  final String? shiftIdAwal;
  final String? shiftIdAkhir;
  final String? alasanTukar;

  final String? divisionName;
  final String? subDivisionName;
  final String? status;
  final String? comment;
  final List<CardApproverModel> approvers;

  @override
  Widget build(BuildContext context) {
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
            title: tanggalTukar ?? 'Detil Pengajuan',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // STATUS
                CardRowDetail(
                  label: ShiftSwitchLabel.status,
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
                        ShiftSwitchCommentBottomSheet(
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
                  label: ShiftSwitchLabel.employeeCode,
                  value: employeeCode ?? '-',
                ),

                // NAMA KARYAWAN
                CardRowDetail(
                  label: ShiftSwitchLabel.employeeName,
                  value: employeeName ?? '-',
                ),

                // NAMA DIVISI
                CardRowDetail(
                  label: ShiftSwitchLabel.divisionName,
                  value: divisionName ?? '-',
                ),

                // NAMA SUB DIVISI
                CardRowDetail(
                  label: ShiftSwitchLabel.subDivisionName,
                  value: subDivisionName ?? '-',
                ),

                // DATE SWITCH & SHIFT AWAL
                CardRowDetailWithMultiple(
                  colData: [
                    CardRowDetailWithMultipleColsModel(
                      label: ShiftSwitchLabel.tanggalTukar,
                      value: tanggalTukar ?? '-',
                    ),
                    CardRowDetailWithMultipleColsModel(
                      label: 'Jadwal Pengaju',
                      value: shiftIdAwal ?? '-',
                    ),
                  ],
                ),

                // EMPLOYEE SWITCH & SHIFT AKHIR
                CardRowDetailWithMultiple(
                  colData: [
                    CardRowDetailWithMultipleColsModel(
                      label: ShiftSwitchLabel.pegawaiIdKepada,
                      value: pegawaiIdKepada ?? '-',
                    ),
                    CardRowDetailWithMultipleColsModel(
                      label: 'Jadwal yang Ditukar',
                      value: shiftIdAkhir ?? '-',
                    ),
                  ],
                ),

                // DESKRIPSI
                CardRowDetail(
                  withDivider: false,
                  label: ShiftSwitchLabel.alasanTukar,
                  value: (alasanTukar ?? '-'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

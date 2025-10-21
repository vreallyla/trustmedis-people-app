import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_round_with_opts.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_comment_approver.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_approver_statuses.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_row_details.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_head.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_image_zoom.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LeaveDetails extends StatelessWidget {
  const LeaveDetails({
    super.key,
    this.isLoading = true,
    this.employeeCode,
    this.employeeName,
    this.leaveId,
    this.dates,
    this.description,
    this.countDate,
    this.status,
    this.comment,
    this.divisionName,
    this.subDivisionName,
    this.fileImage,
    this.cardOthers = const [],
    this.approvers = const [],
  });

  final bool isLoading;
  final String? employeeCode;
  final String? employeeName;
  final String? leaveId;
  final List<String>? dates;
  final String? description;
  final String? countDate;
  final String? status;
  final String? comment;
  final String? divisionName;
  final String? subDivisionName;
  final InputFilesModel? fileImage;
  final List<Widget>? cardOthers;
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
            title: 'Detil Pengajuan',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // STATUS
                CardRowDetail(
                  label: LeaveLabel.status,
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
                  label: LeaveLabel.employeeCode,
                  value: employeeCode ?? '-',
                ),

                // NAMA KARYAWAN
                CardRowDetail(
                  label: LeaveLabel.employeeName,
                  value: employeeName ?? '-',
                ),

                // NAMA DIVISI
                if (divisionName != null)
                  CardRowDetail(
                    label: LeaveLabel.divisionName,
                    value: divisionName ?? '-',
                  ),

                // NAMA SUB DIVISI
                if (subDivisionName != null)
                  CardRowDetail(
                    label: LeaveLabel.subDivisionName,
                    value: subDivisionName ?? '-',
                  ),

                // JENIS
                CardRowDetail(
                  label: LeaveLabel.leaveId,
                  value: leaveId ?? '-',
                ),

                // DATE IN
                CardRowDetail(
                  label: LeaveLabel.date,
                  value: dates is List
                      ? dates!.length == 1
                          ? getCurrentDate(date: DateTime.parse(dates![0]))
                          : "- ${(dates ?? []).map((e) => getCurrentDate(date: DateTime.parse(e))).join("\n- ")}"
                      : '-',
                ),

                // TOTAL HOURS
                CardRowDetail(
                  label: LeaveLabel.countDate,
                  value: "${(countDate ?? '0')} Hari",
                ),

                // DESKRIPSI
                CardRowDetail(
                  label: LeaveLabel.description,
                  value: (description ?? '-'),
                ),

                // FILE SUPPORT
                CardRowDetail(
                  withDivider: false,
                  label: LeaveLabel.fileId,
                  child: fileImage != null
                      ? InkWell(
                          onTap: () => Get.dialog(
                              MDialogImageZoom(imageUrl: fileImage!.url)),
                          child: MText(
                            text: fileImage!.label,
                            isBold: true,
                            color: MColors.blue.l5,
                            level: MTextLevel.sm,
                          ),
                        )
                      : const MText(
                          text: '-',
                          isBold: true,
                          level: MTextLevel.sm,
                        ),
                ),
              ],
            ),
          ),

          ...(cardOthers ?? []).map<Widget>(
            (e) => Column(
              children: [
                const MSpacingGap(
                  level: SpacingLevel.l2_5,
                ),
                e
              ],
            ),
          ),
        ],
      ),
    );
  }
}

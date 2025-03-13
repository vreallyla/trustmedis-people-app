import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_row_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class DataListWithDateAndCategoryFilterVars {
  static String statusRowAll = 'all';
  static String statusRowApprove = 'approve';
  static String statusRowPending = 'pending';
  static String statusRowReject = 'reject';

  static String statusRowAllLabel = 'Semua';
  static String statusRowApproveLabel = 'Disetujui';
  static String statusRowPendingLabel = 'Menunggu';
  static String statusRowRejectLabel = 'Ditolak';

  static String? getStatusQuery(String? status) {
    if (status == DataListWithDateAndCategoryFilterVars.statusRowApprove) {
      return 'APPROVED';
    }

    if (status == DataListWithDateAndCategoryFilterVars.statusRowReject) {
      return 'REJECTED';
    }
    if (status == DataListWithDateAndCategoryFilterVars.statusRowPending) {
      return 'PENDING';
    }

    return null;
  }

  static String getStatusLabel(String? status) {
    String response = DataListWithDateAndCategoryFilterVars.statusRowPending;

    if ((status == 'APPROVED')) {
      response = DataListWithDateAndCategoryFilterVars.statusRowApprove;
    }
    if ((status == 'REJECTED')) {
      response = DataListWithDateAndCategoryFilterVars.statusRowReject;
    }

    return response;
  }

  static String getLabel(String? status) {
    String response =
        DataListWithDateAndCategoryFilterVars.statusRowPendingLabel;

    if ((status == 'APPROVED')) {
      response = DataListWithDateAndCategoryFilterVars.statusRowApproveLabel;
    }
    if ((status == 'REJECTED')) {
      response = DataListWithDateAndCategoryFilterVars.statusRowRejectLabel;
    }

    return response;
  }

  static List<CardTransRowStatus> statusOpts = [
    CardTransRowStatus(
      bgColor: MColors.yellow.l6,
      textColor: Colors.white,
      iconify: 'tabler:clock-hour-8',
      value: statusRowPending,
      label: statusRowPendingLabel,
    ),
    CardTransRowStatus(
      bgColor: MColors.greenIHC.l6,
      textColor: Colors.white,
      iconify: 'tabler:check',
      value: statusRowApprove,
      label: statusRowApproveLabel,
    ),
    CardTransRowStatus(
      bgColor: MColors.red.l6,
      textColor: Colors.white,
      iconify: 'tabler:x',
      value: statusRowReject,
      label: statusRowRejectLabel,
    ),
  ];

  static List<CardTransFilterCategory> categoryOpts = [
    CardTransFilterCategory(label: statusRowAllLabel, value: statusRowAll),
    ...statusOpts
        .map((e) => CardTransFilterCategory(label: e.label, value: e.value))
        .toList(),
  ];
}

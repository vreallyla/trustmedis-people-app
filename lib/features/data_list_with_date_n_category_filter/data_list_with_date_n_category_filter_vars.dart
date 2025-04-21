import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_row_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class DataListWithDateAndCategoryFilterVars {
  static String statusRowAll = 'all';
  static String statusRowApprove = 'approve';
  static String statusRowPending = 'pending';
  static String statusRowReject = 'reject';
  static String statusRowCancel = 'cancel';

  static String statusRowAllLabel = 'Semua';
  static String statusRowApproveLabel = 'Disetujui';
  static String statusRowPendingLabel = 'Menunggu';
  static String statusRowRejectLabel = 'Ditolak';
  static String statusRowCancelLabel = 'Dibatalkan';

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
    if (status == DataListWithDateAndCategoryFilterVars.statusRowCancel) {
      return 'CANCELLED';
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
    if ((status == 'CANCELLED')) {
      response = DataListWithDateAndCategoryFilterVars.statusRowCancel;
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
    if ((status == 'CANCELLED')) {
      response = DataListWithDateAndCategoryFilterVars.statusRowCancelLabel;
    }

    return response;
  }

  static List<CardTransRowStatus> statusOpts = [
    CardTransRowStatus(
      bgColor: MColors.yellow.l2,
      textColor: MColors.yellow.l9,
      iconify: 'tabler:clock-hour-8',
      value: statusRowPending,
      label: statusRowPendingLabel,
    ),
    CardTransRowStatus(
      bgColor: MColors.greenIHC.l2,
      textColor: MColors.greenIHC.l8,
      iconify: 'tabler:check',
      value: statusRowApprove,
      label: statusRowApproveLabel,
    ),
    CardTransRowStatus(
      bgColor: MColors.red.l1,
      textColor: MColors.red.l6,
      iconify: 'tabler:x',
      value: statusRowReject,
      label: statusRowRejectLabel,
    ),
    CardTransRowStatus(
      bgColor: MColors.grey.l2,
      textColor: MColors.grey.l5,
      iconify: 'tabler:x',
      value: statusRowCancel,
      label: statusRowCancelLabel,
    ),
  ];

  static List<CardTransFilterCategory> categoryOpts = [
    CardTransFilterCategory(label: statusRowAllLabel, value: statusRowAll),
    ...statusOpts
        .where((element) => element.value != statusRowCancel)
        .map((e) => CardTransFilterCategory(label: e.label, value: e.value))
        .toList(),
  ];

  static List<CardTransFilterCategory> categoryWithCanceledOpts = [
    CardTransFilterCategory(label: statusRowAllLabel, value: statusRowAll),
    ...statusOpts
        .map((e) => CardTransFilterCategory(label: e.label, value: e.value))
        .toList(),
  ];
}

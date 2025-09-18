import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class LeaveApprovalTabtModel {
  static List<Tab1Model> tabs = [
    Tab1Model(
      label: 'Pending',
      value: RLeaveQuery.statusPending,
      iconAsset: Assets.iconClockMini,
    ),
    Tab1Model(
      label: 'Approved',
      value: RLeaveQuery.statusApproved,
      iconAsset: Assets.iconCheckMini,
    ),
    Tab1Model(
      label: 'Rejected',
      value: RLeaveQuery.statusRejected,
      iconAsset: Assets.iconTimesMini,
    ),
  ];

  static List<TabColors> statusColors = [
    TabColors(
      color: MColors.yellow.l7,
      value: RLeaveQuery.statusPending,
    ),
    TabColors(
      color: MColors.secondary.l6,
      value: RLeaveQuery.statusApproved,
    ),
    TabColors(
      color: MColors.red.l6,
      value: RLeaveQuery.statusRejected,
    ),
  ];
}

class TabColors {
  final String value;
  final Color color;

  const TabColors({
    required this.value,
    required this.color,
  });
}

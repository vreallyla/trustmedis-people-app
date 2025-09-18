import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/models/shift_switch_approval_tab_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class TLeaveDetailModel {
  final String label;
  final String key;
  String? value;
  Color? color;

  TLeaveDetailModel({
    required this.label,
    required this.key,
    this.value,
    this.color,
  });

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

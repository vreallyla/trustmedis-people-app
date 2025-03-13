import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_leave_detail/t_leave_detail_model.dart';

class TLeaveDetailVars {
  static String kStatus = 'status';
  static String kEmployeNumb = 'employee_number';
  static String kName = 'name';
  static String kLeaveType = 'leave_type';
  static String kStartDate = 'start_date';
  static String kEndDate = 'end_date';
  static String kTotalDay = 'total_day';

  static String kReason = 'reason';

  int? approvalId;
  int? leaveId;

  String approveConfirmTitle = 'Approve Request';
  String approveConfirmMsg(String? employeeName) =>
      'Are you sure you want to Approve the leave request ${employeeName == null ? '' : 'for $employeeName'}?';

  String rejectConfirmTitle = 'Reject Request';
  String rejectConfirmMsg(String? employeeName) =>
      'Are you sure you want to Reject the leave request ${employeeName == null ? '' : 'for $employeeName'}?';

  final List<TLeaveDetailModel> data = [
    TLeaveDetailModel(
      label: 'Status',
      key: kStatus,
      value: 'Pending',
    ),
    TLeaveDetailModel(
      label: 'Employee Number',
      key: kEmployeNumb,
      value: 'S-001',
    ),
    TLeaveDetailModel(label: 'Name', key: kName, value: 'John Doe'),
    TLeaveDetailModel(
        label: 'Leave Type', key: kLeaveType, value: 'Cuti Tahunan'),
    TLeaveDetailModel(
      label: 'Start Date',
      key: kStartDate,
      value: 'Maret 7, 2023',
    ),
    TLeaveDetailModel(
      label: 'End Date',
      key: kEndDate,
      value: 'Maret 7, 2023',
    ),
    TLeaveDetailModel(
      label: 'Total Day',
      key: kTotalDay,
      value: '1 Day',
    ),
    TLeaveDetailModel(
      label: 'Reason',
      key: kReason,
      value: 'need to healing',
    ),
  ];

  void updateData(Map<String, String?> data) {
    for (final dt in this.data) {
      final value = data[dt.key];
      dt.value = value is String ? value : null;
    }
  }

  String? getValue(String key) {
    final response = (data.firstWhereOrNull((element) => element.key == key));

    if (response == null) return null;

    return response.value;
  }

  void updateColor(Map<String, Color?> data) {
    for (final dt in this.data) {
      final value = data[dt.key];
      dt.color = value;
    }
  }
}

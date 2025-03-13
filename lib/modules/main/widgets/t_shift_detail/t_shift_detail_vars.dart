import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_shift_detail/t_shift_detail_model.dart';

class TShiftDetailVars {
  static String kStatus = 'status';
  static String kEmployeNumb = 'employee_number';
  static String kName = 'name';
  static String kDate = 'date';
  static String kCurrShift = 'curr_shift';
  static String kNewShift = 'new_shift';
  static String kReason = 'reason';

  int? approvalId;
  int? shitfId;

  String approveConfirmTitle = 'Approve Request';
  String approveConfirmMsg(String? employeeName) =>
      'Are you sure you want to Approve the switch shift request ${employeeName == null ? '' : 'for $employeeName'}?';

  String rejectConfirmTitle = 'Reject Request';
  String rejectConfirmMsg(String? employeeName) =>
      'Are you sure you want to Reject the switch shift request ${employeeName == null ? '' : 'for $employeeName'}?';

  final List<TShiftDetailModel> data = [
    TShiftDetailModel(
      label: 'Status',
      key: kStatus,
      value: 'Pending',
    ),
    TShiftDetailModel(
      label: 'Employee Number',
      key: kEmployeNumb,
      value: 'S-001',
    ),
    TShiftDetailModel(label: 'Name', key: kName, value: 'John Doe'),
    TShiftDetailModel(
      label: 'Date',
      key: kDate,
      value: 'Maret 7, 2023',
    ),
    TShiftDetailModel(label: 'Current Shift', key: kCurrShift, value: 'Pagi'),
    TShiftDetailModel(
      label: 'New Shift',
      key: kNewShift,
      value: 'Malam',
    ),
    TShiftDetailModel(
      label: 'Reason',
      key: kReason,
      value: 'need to healing',
    ),
  ];

  void updateValue(Map<String, String?> data) {
    for (final dt in this.data) {
      final value = data[dt.key];
      dt.value = value is String ? value : null;
    }
  }

  void updateColor(Map<String, Color?> data) {
    for (final dt in this.data) {
      final value = data[dt.key];
      dt.color = value;
    }
  }

  String? getValue(String key) {
    final response = (data.firstWhereOrNull((element) => element.key == key));

    if (response == null) return null;

    return response.value;
  }
}

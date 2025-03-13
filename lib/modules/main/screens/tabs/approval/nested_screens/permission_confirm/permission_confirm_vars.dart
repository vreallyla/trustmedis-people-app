import 'package:collection/collection.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/permission_confirm/permission_confirm_model.dart';

class PermissionConfirmVars {
  static String kDateofBirth = 'date_of_birth';
  static String kAge = 'age';
  static String kPhoneNumber = 'phone_number';
  static String kEmail = 'email';

  static String kStatus = 'status';
  static String kEmployeNumb = 'employee_number';
  static String kName = 'name';
  static String kDate = 'date';
  static String kCurrShift = 'curr_shift';
  static String kNewShift = 'new_shift';
  static String kReason = 'reason';

  final List<PermissionConfirmModel> data = [
    PermissionConfirmModel(
      label: 'Status',
      key: kStatus,
      value: 'Pending',
    ),
    PermissionConfirmModel(
      label: 'Employee Number',
      key: kEmployeNumb,
      value: 'S-001',
    ),
    PermissionConfirmModel(label: 'Name', key: kName, value: 'John Doe'),
    PermissionConfirmModel(
      label: 'Date',
      key: kDate,
      value: 'Maret 7, 2023',
    ),
    PermissionConfirmModel(
        label: 'Current Shift', key: kCurrShift, value: 'Pagi'),
    PermissionConfirmModel(
      label: 'New Shift',
      key: kNewShift,
      value: 'Malam',
    ),
    PermissionConfirmModel(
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
}

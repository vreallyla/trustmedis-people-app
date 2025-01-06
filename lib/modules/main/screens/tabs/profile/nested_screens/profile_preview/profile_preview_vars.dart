import 'package:collection/collection.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_preview/profile_preview_model.dart';

class ProfilePreviewVars {
  static String kEmployeNumb = 'employee_number';
  static String kName = 'name';
  static String kDateofBirth = 'date_of_birth';
  static String kAge = 'age';
  static String kPhoneNumber = 'phone_number';
  static String kEmail = 'email';

  final List<ProfilePreviewModel> data = [
    ProfilePreviewModel(
      label: 'Employee Number',
      key: kEmployeNumb,
    ),
    ProfilePreviewModel(
      label: 'Name',
      key: kName,
    ),
    ProfilePreviewModel(
      label: 'Date of Birth',
      key: kDateofBirth,
    ),
    ProfilePreviewModel(
      label: 'Age',
      key: kAge,
    ),
    ProfilePreviewModel(
      label: 'Phone Number',
      key: kPhoneNumber,
    ),
    ProfilePreviewModel(
      label: 'Email',
      key: kEmail,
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

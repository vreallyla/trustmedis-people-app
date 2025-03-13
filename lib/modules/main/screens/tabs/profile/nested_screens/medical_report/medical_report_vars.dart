import 'package:collection/collection.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/medical_report/medical_report_model.dart';

class MedicalReportVars {
  static String kBlood = 'blood';

  final List<MedicalReportModel> data = [
    MedicalReportModel(
      label: 'Blood',
      key: kBlood,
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

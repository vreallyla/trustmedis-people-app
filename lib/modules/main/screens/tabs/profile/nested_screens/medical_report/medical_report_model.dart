class MedicalReportModel {
  final String label;
  final String key;
  String? value;

  MedicalReportModel({
    required this.label,
    required this.key,
    this.value,
  });
}

class ProfileDetailModel {
  final String label;
  final String key;
  String? value;

  ProfileDetailModel({
    required this.label,
    required this.key,
    this.value,
  });
}

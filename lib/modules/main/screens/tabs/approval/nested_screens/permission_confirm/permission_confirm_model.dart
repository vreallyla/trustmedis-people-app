class PermissionConfirmModel {
  final String label;
  final String key;
  String? value;

  PermissionConfirmModel({
    required this.label,
    required this.key,
    this.value,
  });
}

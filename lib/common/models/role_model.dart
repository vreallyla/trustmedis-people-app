class RoleModel {
  final String code;
  final String name;
  final String? desc;

  RoleModel({required this.code, required this.name, this.desc});

  Map<String, dynamic> get toMap {
    return {
      'code': code,
      'name': name,
      'desc': desc,
    };
  }
}

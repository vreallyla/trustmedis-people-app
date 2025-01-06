import 'package:collection/collection.dart';

class RoleVars {
  static String cStaff = "003";
  static String cStaffFungsi = "004";
  static String cPimpinan = "005";

  final data = [
    RoleRow(code: cStaff, name: "Staff"),
    RoleRow(code: cStaffFungsi, name: "Staff Fungsi"),
    RoleRow(code: cPimpinan, name: "Pimpinan"),
  ];

  bool roleIsValid(String code) {
    return data.firstWhereOrNull((element) => element.code == code) != null;
  }
}

class RoleRow {
  final String code;
  final String name;

  RoleRow({required this.code, required this.name});

  Map<String, dynamic> get toMap => {
        'code': code,
        'name': name,
      };

  @override
  String toString() {
    return toMap.toString();
  }
}

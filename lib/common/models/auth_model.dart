import 'package:simfonia_hcis/common/models/branch_model.dart';
import 'package:simfonia_hcis/common/models/role_model.dart';

class AuthModel {
  String? token;
  int? employeeId;
  String? name;
  String? email;
  String? nik;
  String? photo;
  String? branch;
  bool isOpenNotifFromBg = false;
  List<RoleModel> roles = [];

  AuthModel({
    this.token,
    this.name,
    this.email,
    this.nik,
    this.photo,
    this.branch,
    this.isOpenNotifFromBg = false,
    this.roles = const [],
  });

  Map<String, dynamic> get toMap {
    return {
      'token': token,
      'name': name,
      'email': email,
      'nik': nik,
      'photo': photo,
      'branch': branch,
      'isOpenNotifFromBg': isOpenNotifFromBg,
      'roles': roles.map((e) => e.toMap).toList()
    };
  }

  void fromMap(Map<String, dynamic> data) {
    List<RoleModel> setRoles = [
      for (final dt in (data['roles'] is List ? data['roles'] : [])
          .whereType<Map>()
          .where(((e) => e['id'] is String? && e['name'] is String?)))
        RoleModel(
          code: dt['kode'],
          name: dt['nama'],
        )
    ];

    if (data.containsKey('branch') && data['branch'] is String?) {
      // exc: invalid branch
      // if (data['branch'] != null &&
      //     !BranchModel().checkBranchValid(data['branch'])) {
      //   throw 'branch code is invalid';
      // }
      branch = data['branch'];
    }

    token = data['token'] is String ? data['token'] : null;
    name = data['name'] is String ? data['name'] : null;
    email = data['email'] is String ? data['email'] : null;
    nik = data['nik'] is String ? data['nik'] : null;
    photo = data['photo'] is String ? data['photo'] : null;
    isOpenNotifFromBg =
        data['isOpenNotifFromBg'] is bool ? data['isOpenNotifFromBg'] : false;
    roles = setRoles;
  }

  void reset() {
    token = null;
    employeeId = null;
    name = null;
    email = null;
    nik = null;
    photo = null;
    isOpenNotifFromBg = false;
    roles = [];
  }
}

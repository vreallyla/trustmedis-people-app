import 'package:get/get.dart';

class AuthCredentialModel {
  final Rx<String?> token = (null as String?).obs;
  final Rx<String?> name = (null as String?).obs;
  final Rx<String?> email = (null as String?).obs;
  final Rx<String?> nik = (null as String?).obs;
  final Rx<String?> photo = (null as String?).obs;
  final roles = <AuthRolesModel>[].obs;

  Map<String, dynamic> get toMap {
    return {
      'token': token.value,
      'name': name.value,
      'email': email.value,
      'nik': nik.value,
      'photo': photo.value,
      'roles': roles.map((e) => e.toMap).toList()
    };
  }

  void fromMap(Map<String, dynamic> data) {
    token.value = data['token'] is String ? data['token'] : null;
    name.value = data['name'] is String ? data['name'] : null;
    email.value = data['email'] is String ? data['email'] : null;
    nik.value = data['nik'] is String ? data['nik'] : null;
    photo.value = data['photo'] is String ? data['photo'] : null;
    roles.value = data['roles'] is List
        ? data['roles'].map((e) => AuthRolesModel(
              id: e['id'],
              name: e['name'],
              desc: e['desc'],
            ))
        : [];
  }
}

class AuthRolesModel {
  final String id;
  final String name;
  final String? desc;

  AuthRolesModel({required this.id, required this.name, this.desc});

  Map<String, dynamic> get toMap {
    return {
      'id': id,
      'name': name,
      'desc': desc,
    };
  }
}

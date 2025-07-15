import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/role_vars.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/constants/storage_keys.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/models/auth_model.dart';
import 'package:trustmedis_careezy/common/models/role_model.dart';

class AuthCredentialController extends GetxController {
  final storageC = StorageController();
  final credentialKey = StorageKeys.credentialJWT;
  final Rx<AuthModel> vars = AuthModel().obs;

  /// made this if you need cancel you worker
  late Worker everDebounce;

  @override
  void onInit() {
    // check token
    everDebounce = debounce(vars, (val) {
      final routeIsOutside = [
        RouteKeys().auth,
        RouteKeys().splashScreen,
      ].contains(Get.currentRoute);

      if (val.token != null &&
          routeIsOutside &&
          !vars.value.isOpenNotifFromBg) {
        // Get.offAllNamed(RouteKeys().main);
      }
    }, time: const Duration(milliseconds: 300));

    super.onInit();
  }

  @override
  void onClose() {
    disposeWorker();
    super.onClose();
  }

  void disposeWorker() {
    everDebounce.dispose();
  }

  void updateProfile({
    String? email,
    String? name,
    String? photo,
  }) {
    vars.update((val) {
      if (photo != null) val?.photo = photo;
      if (email != null) val?.email = email;
      val?.employeeName = name;
    });
  }

  void setAuth({
    required String token,
    int? employeeId,
    String? name,
    String? email,
    String? nik,
    String? branch,
    String? photo,
    List<RoleModel> roles = const [],
  }) {
    //  save token to localstorage
    storageC.setToken(token);

    if (branch != null) storageC.setBranch(branch);

    // update state management
    vars.update((val) {
      if (branch != null) {
        val?.branch = branch;
      }

      val?.token = token;
      val?.employeeId = employeeId;
      val?.employeeName = name;
      val?.email = email;
      val?.nik = nik;
      val?.photo = photo;
      val?.roles = roles;
    });
  }

  void removeAuth() {
    storageC.removeToken();
    storageC.removeBranch();
    vars.value.reset();
    Get.offAllNamed(RouteKeys().auth);
  }

  bool isStaff() =>
      vars.value.roles
          .firstWhereOrNull((element) => element.code == RoleVars.cStaff) !=
      null;

  bool isStaffFungsi() =>
      vars.value.roles.firstWhereOrNull(
          (element) => element.code == RoleVars.cStaffFungsi) !=
      null;

  bool isPimpinan() =>
      vars.value.roles
          .firstWhereOrNull((element) => element.code == RoleVars.cPimpinan) !=
      null;
}

import 'dart:convert';

import 'package:trustmedis_careezy/common/constants/storage_keys.dart';
import 'package:trustmedis_careezy/common/models/persistents/tnc.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/device_info_helpers.dart';
import 'package:trustmedis_careezy/common/utils/fcm_helpers.dart';
import 'package:trustmedis_careezy/common/utils/storage_persistent_helpers.dart';

class StorageController {
  final storage = StoragePersistentHelpers();

  bool isFirstLaunched() {
    final check = storage.getData(StorageKeys.firstLaunched);

    return check is bool ? check : true;
  }

  void changeFirstLaunched(bool cond) {
    storage.setData(StorageKeys.firstLaunched, cond);
  }

  void setLastReqJwt({DateTime? value}) {
    storage.setData(
        StorageKeys.lastReqJwt, dateToIsoString(date: value ?? DateTime.now()));
  }

  DateTime getLastReqJwt() {
    final String? ref = storage.getData(StorageKeys.lastReqJwt);
    return ref == null ? DateTime.now() : DateTime.parse(ref);
  }

  void setLastFetched({DateTime? value}) {
    storage.setData(StorageKeys.lastFetched, dateToIsoString(date: value));
  }

  DateTime getLastFetched() {
    final String? ref = storage.getData(StorageKeys.lastFetched);
    return ref == null ? DateTime.now() : DateTime.parse(ref);
  }

  String? getDeviceId() {
    return storage.getData(StorageKeys.deviceId);
  }

  Future<void> setDeviceId() async {
    if (getDeviceId() is! String) {
      storage.setData(StorageKeys.deviceId, await DeviceInfo.id());
    }
  }

  String? getFcmCredentials() {
    return storage.getData(StorageKeys.fcmToken);
  }

  void setFcmCredentials(String token) {
    storage.setData(StorageKeys.fcmToken, token);
  }

  String? getToken() {
    final resp = storage.getData(StorageKeys.credentialJWT);
    return resp is String ? resp : null;
  }

  void setToken(String token) {
    storage.setData(StorageKeys.credentialJWT, token);
  }

  void removeToken() {
    storage.removeData(StorageKeys.credentialJWT);
  }

  Future<void> updateFcmCredentials() async {
    storage.setData(StorageKeys.fcmToken, await FcmHelpers().getFcmToken());
  }

  String? getBranch() {
    final resp = storage.getData(StorageKeys.branchCode);
    return resp is String ? resp : null;
  }

  void setBranch(String branchCode) {
    storage.setData(StorageKeys.branchCode, branchCode);
  }

  void removeBranch() {
    storage.removeData(StorageKeys.branchCode);
  }

  void setTncData(
    String version,
  ) {
    storage.setData(
        StorageKeys.tncData,
        json.encode({
          'version': version,
          'date': dateToIsoString(date: DateTime.now()),
        }));
  }

  TnCModel? getTncData() {
    dynamic refs = storage.getData(
      StorageKeys.tncData,
    );

    return refs is String && refs.isNotEmpty
        ? TnCModel.fromJson(json.decode(refs))
        : null;
  }

  void removeTncData() {
    storage.removeData(StorageKeys.tncData);
  }
}

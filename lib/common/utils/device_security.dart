import 'dart:io';

import 'package:flutter/services.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

class DeviceSecurity {
  static const MethodChannel _channel = MethodChannel('developer_mode_channel');

  // Cek apakah Developer Mode aktif
  static Future<bool> isDeveloperModeEnabled() async {
    if (Platform.isIOS) return false;
    try {
      final bool isDevMode = await _channel.invokeMethod('isDeveloperMode');
      return isDevMode;
    } on PlatformException catch (e) {
      Logger().error("Failed to get developer mode status: '${e.message}'.");
      return false;
    }
  }

  // Cek apakah perangkat dalam kondisi root
  static Future<bool> isDeviceRooted() async {
    if (Platform.isIOS) return false;
    try {
      final bool isRooted = await _channel.invokeMethod('isDeviceRooted');
      return isRooted;
    } on PlatformException catch (e) {
      Logger().error("Failed to get root status: '${e.message}'.");
      return false;
    }
  }
}

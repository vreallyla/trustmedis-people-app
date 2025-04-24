import 'package:flutter/services.dart';

class DeviceSecurity {
  static const MethodChannel _channel = MethodChannel('developer_mode_channel');

  // Cek apakah Developer Mode aktif
  static Future<bool> isDeveloperModeEnabled() async {
    try {
      final bool isDevMode = await _channel.invokeMethod('isDeveloperMode');
      return isDevMode;
    } on PlatformException catch (e) {
      print("Failed to get developer mode status: '${e.message}'.");
      return false;
    }
  }

  // Cek apakah perangkat dalam kondisi root
  static Future<bool> isDeviceRooted() async {
    try {
      final bool isRooted = await _channel.invokeMethod('isDeviceRooted');
      return isRooted;
    } on PlatformException catch (e) {
      print("Failed to get root status: '${e.message}'.");
      return false;
    }
  }
}

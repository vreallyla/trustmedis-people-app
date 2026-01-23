import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';

abstract class DeviceInfo {
  static Future<dynamic> details() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      final iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo;
    } else if (Platform.isAndroid) {
      final androidDeviceInfo = await deviceInfo.androidInfo;

      return androidDeviceInfo;
    }
  }

  static Future<String?> id() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      final iosDeviceInfo = await deviceInfo.iosInfo;
      return (iosDeviceInfo.identifierForVendor ?? '') +
          StringHelpers.generateRandomString(Random().nextInt(16 - 8 + 1));
      ;
    } else if (Platform.isAndroid) {
      final androidDeviceInfo = await deviceInfo.androidInfo;

      return androidDeviceInfo.fingerprint +
          StringHelpers.generateRandomString(Random().nextInt(16 - 8 + 1));
    }

    return null;
  }

// TODO:: CHECK UP IOS RESPONSE
  static Future<String?> deviceName() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      final iosDeviceInfo = await deviceInfo.iosInfo;

      return "${iosDeviceInfo.model} | ${iosDeviceInfo.name} | ${iosDeviceInfo.systemVersion}";
    } else if (Platform.isAndroid) {
      final androidDeviceInfo = await deviceInfo.androidInfo;

      return "${androidDeviceInfo.brand} | ${androidDeviceInfo.model} | SDK ${androidDeviceInfo.version.sdkInt}";
    }

    return null;
  }
}

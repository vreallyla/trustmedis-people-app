import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen_controller.dart';

const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'doctugo_nmu_channels', // id
  'doctugo_nmu_notifications', // title
  description:
      'This channel is used for important notifications.', // description
  importance: Importance.high,
  playSound: true,
);

// flutter local notification
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

class NotificationHelpers extends ChangeNotifier {
  final mainC = Get.find<MainController>();
  final attendC = Get.find<CardAttendanceController>();
  final splashC = Get.find<SplashScreenController>();

  void onListener() {
    flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/launcher_icon'),
      ),
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        final payload = response.payload;

        if (payload == null) return;

        await onTapNotification(payload: jsonDecode(payload));
      },
    );
  }

  Future<void> onTapNotification({
    required Map<String, dynamic> payload,
    bool isTerminated = false,
  }) async {
    Logger().info([
      'on redirect with key: ${payload['key'].toString()}',
      'payload: ${jsonEncode(payload)}'
    ], title: 'notification redirect');

    if (payload['key'] is! String) return;

    // relocation function to splash screen
    if (isTerminated) {
      splashC.notifPayload.value = payload;
      return;
    } else {
      splashC.notifPayload.value = null;
    }

// TODO: implement notification redirect
    switch (payload['key']) {
      // case 'REMINDER_CHECKIN_CHECKOUT':
      //   String key = MainVars.tHome;
      //   mainC.updateMenuKey(key);
      //   attendC.reload();

      //   Get.offAndToNamed(RouteKeys().main);

      // break;
      default:
        break;
    }
  }
}

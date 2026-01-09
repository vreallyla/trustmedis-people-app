import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_vars.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen_controller.dart';
import 'package:url_launcher/url_launcher.dart';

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

bool _isNotificationPluginInitialized = false;

class NotificationHelpers extends ChangeNotifier {
  final mainC = Get.find<MainController>();
  final attendC = Get.find<CardAttendanceController>();
  final splashC = Get.find<SplashScreenController>();

  void onListener() {
    if (_isNotificationPluginInitialized) {
      return;
    }

    flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/launcher_icon'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        ),
      ),
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        final payload = response.payload;

        if (payload == null) return;

        await onTapNotification(payload: jsonDecode(payload));
      },
    );

    _isNotificationPluginInitialized = true;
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

    switch (payload['key']) {
      // case 'REMINDER_CHECKIN_CHECKOUT':
      //   String key = MainVars.tHome;
      //   mainC.updateMenuKey(key);
      //   attendC.reload();

      //   Get.offAndToNamed(RouteKeys().main);
      case 'OPEN_EXTERNAL_URL':
        if (payload['targetUrl'] == null) return;

        await launchUrl(
          Uri.parse(payload['targetUrl']),
          mode: LaunchMode.externalApplication,
        );

        break;
      case 'OPEN_IN_APP_URL':
        if (payload['targetUrl'] == null) return;

        await launchUrl(
          Uri.parse(payload['targetUrl']),
          mode: LaunchMode.inAppBrowserView,
        );
        break;

      case 'REDIRECT_TO_ROUTE':
        if (payload['redirectRoute'] == null) return;
        String key = MainVars.tHome;
        mainC.updateMenuKey(key);

        // if the app is not terminated, we can redirect to the main screen
        Get.offAllNamed(RouteKeys().main);
        const Duration(milliseconds: 500);

        Get.toNamed(payload['redirectRoute'],
            arguments: json.decode(payload['arguments']) ?? {});

        break;
      case 'ANNOUNCEMENT':
        String key = MainVars.tHome;
        mainC.updateMenuKey(key);

        // if the app is not terminated, we can redirect to the main screen
        Get.offAllNamed(RouteKeys().main);
        const Duration(milliseconds: 500);

        Get.toNamed(
          RouteKeys().announceDetails.replaceFirst(
                ':id',
                (payload['id'] ?? '').toString(),
              ),
        );

        break;
      // break;
      default:
        break;
    }
  }
}

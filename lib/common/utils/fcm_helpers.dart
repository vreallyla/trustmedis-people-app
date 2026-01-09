import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/utils/device_info_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/notification_helpers.dart';

// firebase background message handler
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  Logger().info('A new messageopen app event was published');
}

@pragma('vm:entry-point')
Future<void> _onFirebaseMessageTap({
  required RemoteMessage message,
  bool isTerminated = false,
}) async {
  Logger().info('A new messageopen app event was published');

  await NotificationHelpers().onTapNotification(
    payload: message.data,
    isTerminated: isTerminated,
  );
}

class FcmHelpers {
  final _fcm = FirebaseMessaging.instance;

  Future<bool> checkSupported() {
    return FirebaseMessaging.instance.isSupported();
  }

  void onInit() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  void onListener() async {
    NotificationHelpers().onListener();

    // on background message received
    FirebaseMessaging.onMessageOpenedApp
        .listen((message) => _onFirebaseMessageTap(message: message));

    // when foreground message received then show notification w/ flutter local notification
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      AppleNotification? ios = message.notification?.apple;

      // String? imageUrl = message.notification?.android?.imageUrl;

      if (notification != null && (android != null || ios != null)) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              color: Colors.blue,
              playSound: true,
              // icon: 'mipmap-mdpi/ic_lancher',
            ),
            iOS: const DarwinNotificationDetails(
              presentAlert: true,
              presentBadge: true,
              presentSound: true,
            ),
          ),
          payload: jsonEncode(message.data),
        );
      }
    });

    // on terminated (app closed)
    await FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) async {
      if (message == null) return;

      return await _onFirebaseMessageTap(message: message, isTerminated: true);
    });
  }

  Future<void> checkPermissions() async {
    final settings = await FirebaseMessaging.instance.requestPermission();

    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      // still didnot give access? just skip other parts. This user will not get notification anyway
      Logger().info('notification not allow');
      return;
    }
  }

  Future<String?> getFcmToken() async {
    final settingsBefore = await _fcm.getNotificationSettings();
    print('[FCM] settings(before): ${settingsBefore.authorizationStatus}');

    final perm =
        await _fcm.requestPermission(alert: true, badge: true, sound: true);
    print('[FCM] requestPermission: ${perm.authorizationStatus}');

    final settingsAfter = await _fcm.getNotificationSettings();
    print('[FCM] settings(after): ${settingsAfter.authorizationStatus}');

    // 2) Force auto-init
    await _fcm.setAutoInitEnabled(true);

    if (Platform.isIOS) {
      // 3) iOS: cek APNs token
      String? apns = await _fcm.getAPNSToken();
      print('[FCM] APNS(first): $apns');

      var retry = 0;
      while (apns == null && retry < 20) {
        await Future.delayed(const Duration(milliseconds: 500));
        apns = await _fcm.getAPNSToken();
        retry++;
      }
      print('[FCM] APNS(final): $apns (retry=$retry)');

      if (apns == null) {
        print(
            '[FCM] APNS token NULL -> root issue ada di iOS push setup / device / entitlements.');
        return null;
      }
    }

    String? token = await _fcm.getToken();
    print('[FCM] FCM(getToken): $token');

    if (token == null) {
      await _fcm.deleteToken();
      token = await _fcm.getToken();
      print('[FCM] FCM(after deleteToken+getToken): $token');
    }

    return token;
  }

  Future<void> initToken() async {
    try {
      final token = await getFcmToken();
      final deviceId = await DeviceInfo.id();

      // Handle null values by throwing an exception
      if (token == null || deviceId == null) {
        throw Exception('FCM token, device ID, or device name is null');
      }

      await StorageController().updateFcmCredentials();
      await StorageController().setDeviceId();
    } catch (e, i) {
      Logger().error('fcm token init error');
      // Send error to Sentry with device info and user info
      await Sentry.captureException(
        e,
        stackTrace: i,
        withScope: (scope) async {
          scope.setContexts('Device Info', {
            'deviceId': await DeviceInfo.id(),
            'deviceName': await DeviceInfo.deviceName(),
          });
        },
      );
    }
  }
}

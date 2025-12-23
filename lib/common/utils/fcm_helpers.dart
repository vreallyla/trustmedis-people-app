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

      // String? imageUrl = message.notification?.android?.imageUrl;

      if (notification != null && android != null) {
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
    await _fcm.requestPermission(alert: true, badge: true, sound: true);

    if (Platform.isIOS) {
      // 2) iOS: tunggu APNS token ready
      String? apns = await _fcm.getAPNSToken();

      var retry = 0;
      while (apns == null && retry < 10) {
        await Future.delayed(const Duration(milliseconds: 500));
        apns = await _fcm.getAPNSToken();
        retry++;
      }

      if (apns == null) {
        Logger().error(
            'APNS token belum tersedia. Skip getToken dulu (sering terjadi di simulator / first install).');
        return null;
      }

      Logger().info('APNS Token: $apns');
    }

    final token = await _fcm.getToken();
    Logger().info('FCM Token: $token');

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

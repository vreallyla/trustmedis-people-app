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
    try {
      Logger().info('============ FCM Token Init Started ============');
      Logger().info('[FCM] Platform: ${Platform.operatingSystem}');

      final settingsBefore = await _fcm.getNotificationSettings();
      Logger().info('[FCM] 🔔 Notification Settings (Before Request):');
      Logger().info(
          '   - Authorization Status: ${settingsBefore.authorizationStatus}');
      Logger().info('   - Alert: ${settingsBefore.alert}');
      Logger().info('   - Badge: ${settingsBefore.badge}');
      Logger().info('   - Sound: ${settingsBefore.sound}');

      // Request permission with retry logic
      NotificationSettings? perm;
      try {
        Logger().info('[FCM] 📱 Requesting notification permission...');
        perm = await _fcm.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
        Logger().info(
            '[FCM] ✅ Permission Request Result: ${perm.authorizationStatus}');
      } catch (e) {
        Logger().error('[FCM] ❌ Permission request failed: $e');
        // If permission request fails, try to get current settings
        perm = await _fcm.getNotificationSettings();
        Logger().info(
            '[FCM] 🔄 Fallback to current settings: ${perm.authorizationStatus}');
      }

      final settingsAfter = await _fcm.getNotificationSettings();
      Logger().info('[FCM] 🔔 Notification Settings (After Request):');
      Logger().info(
          '   - Authorization Status: ${settingsAfter.authorizationStatus}');
      Logger().info('   - Alert: ${settingsAfter.alert}');
      Logger().info('   - Badge: ${settingsAfter.badge}');
      Logger().info('   - Sound: ${settingsAfter.sound}');

      // Check if notification permission is denied
      if (settingsAfter.authorizationStatus == AuthorizationStatus.denied) {
        Logger().error('[FCM] ⛔ Notification permission DENIED by user');
        Logger()
            .info('[FCM] 💡 User needs to enable notifications in Settings');
        return null;
      } else if (settingsAfter.authorizationStatus ==
          AuthorizationStatus.authorized) {
        Logger().info('[FCM] ✅ Notification permission AUTHORIZED');
      } else if (settingsAfter.authorizationStatus ==
          AuthorizationStatus.provisional) {
        Logger().info(
            '[FCM] ⚠️ Notification permission PROVISIONAL (iOS quiet notifications)');
      } else {
        Logger().info(
            '[FCM] ⚠️ Notification permission: ${settingsAfter.authorizationStatus}');
      }

      // 2) Force auto-init
      await _fcm.setAutoInitEnabled(true);
      Logger().info('[FCM] 🔧 Auto-init enabled');

      if (Platform.isIOS) {
        Logger().info('[FCM] 🍎 iOS Platform - Checking APNs token...');

        // 3) iOS: cek APNs token
        String? apns = await _fcm.getAPNSToken();
        Logger().info('[FCM] 📲 APNs token (first attempt): ${apns ?? "NULL"}');

        var retry = 0;
        while (apns == null && retry < 20) {
          await Future.delayed(const Duration(milliseconds: 500));
          apns = await _fcm.getAPNSToken();
          retry++;
          if (retry % 5 == 0) {
            Logger().info(
                '[FCM] 🔄 Still waiting for APNs token... (retry: $retry/20)');
          }
        }

        if (apns != null) {
          Logger().info('[FCM] ✅ APNs token received (after $retry retries)');
          Logger().info('[FCM] 📲 APNs Token: ${apns.substring(0, 20)}...');
        } else {
          Logger().error('[FCM] ❌ APNs token is NULL after $retry retries');
          Logger().error('[FCM] 💡 Possible causes:');
          Logger().error('   1. iOS Push Notifications not enabled in Xcode');
          Logger().error('   2. Invalid provisioning profile');
          Logger().error('   3. Running on simulator (APNs not available)');
          Logger().error('   4. Background Modes capability not configured');
          return null;
        }
      }

      Logger().info('[FCM] 🎫 Getting FCM token...');
      String? token = await _fcm.getToken();

      if (token != null) {
        Logger().info('[FCM] ✅ FCM token received successfully');
        Logger().info('[FCM] 🎫 Token: ${token.substring(0, 30)}...');
      } else {
        Logger().error('[FCM] ❌ FCM token is NULL, attempting refresh...');
        await _fcm.deleteToken();
        token = await _fcm.getToken();

        if (token != null) {
          Logger().info('[FCM] ✅ FCM token received after refresh');
          Logger().info('[FCM] 🎫 Token: ${token.substring(0, 30)}...');
        } else {
          Logger().error('[FCM] ❌ FCM token still NULL after refresh');
        }
      }

      Logger().info('============ FCM Token Init Completed ============');
      return token;
    } catch (e, stackTrace) {
      Logger().error('[FCM] ❌❌❌ FATAL ERROR in getFcmToken: $e');
      Logger().error('[FCM] Stack trace: $stackTrace');

      await Sentry.captureException(
        e,
        stackTrace: stackTrace,
        withScope: (scope) async {
          scope.setContexts('FCM Error', {
            'method': 'getFcmToken',
            'platform': Platform.operatingSystem,
          });
        },
      );
      return null;
    }
  }

  Future<void> initToken() async {
    Logger().info('');
    Logger().info('════════════════════════════════════════════════');
    Logger().info('🚀 FCM Initialization Started');
    Logger().info('════════════════════════════════════════════════');

    try {
      final deviceId = await DeviceInfo.id();
      final deviceName = await DeviceInfo.deviceName();

      Logger().info('[FCM] 📱 Device Info:');
      Logger().info('   - Device ID: $deviceId');
      Logger().info('   - Device Name: $deviceName');
      Logger().info('   - Platform: ${Platform.operatingSystem}');

      Logger().info('[FCM] 🎫 Attempting to get FCM token...');
      final token = await getFcmToken();

      // If token is null (permission denied or error), just log and continue
      // The app should still work without FCM
      if (token == null) {
        Logger().error('');
        Logger().error('⚠️⚠️⚠️ FCM TOKEN NOT AVAILABLE ⚠️⚠️⚠️');
        Logger().error('Notifications are DISABLED for this session');
        Logger().error('Possible reasons:');
        Logger().error('  1. User denied notification permission');
        Logger().error('  2. APNs token not available (iOS only)');
        Logger().error('  3. Network/Firebase configuration issue');
        Logger().error('');

        await StorageController().setDeviceId();

        Logger().info('════════════════════════════════════════════════');
        Logger().info(
            '❌ FCM Initialization FAILED (App continues without notifications)');
        Logger().info('════════════════════════════════════════════════');
        Logger().info('');
        return;
      }

      if (deviceId == null) {
        Logger().error('[FCM] ❌ Device ID is null - cannot proceed');

        Logger().info('════════════════════════════════════════════════');
        Logger().info('❌ FCM Initialization FAILED (Device ID error)');
        Logger().info('════════════════════════════════════════════════');
        Logger().info('');
        return;
      }

      Logger().info('[FCM] 💾 Saving FCM credentials to storage...');
      await StorageController().updateFcmCredentials();
      await StorageController().setDeviceId();

      Logger().info('[FCM] ✅ FCM credentials saved successfully');
      Logger().info('[FCM] ✅ Device ID saved successfully');

      Logger().info('');
      Logger().info('════════════════════════════════════════════════');
      Logger().info('✅✅✅ FCM INITIALIZATION SUCCESSFUL ✅✅✅');
      Logger().info('Push notifications are ENABLED and ready!');
      Logger().info('════════════════════════════════════════════════');
      Logger().info('');
    } catch (e, i) {
      Logger().error('');
      Logger().error('❌❌❌ FCM INITIALIZATION ERROR ❌❌❌');
      Logger().error('[FCM] Error: $e');
      Logger().error('[FCM] Stack trace: $i');
      Logger().error('');

      // Send error to Sentry with device info and user info
      await Sentry.captureException(
        e,
        stackTrace: i,
        withScope: (scope) async {
          scope.setContexts('Device Info', {
            'deviceId': await DeviceInfo.id(),
            'deviceName': await DeviceInfo.deviceName(),
            'error': 'FCM initialization failed',
            'platform': Platform.operatingSystem,
          });
        },
      );

      // Still set device ID even if FCM fails
      try {
        Logger().info('[FCM] 🔄 Attempting to save Device ID despite error...');
        await StorageController().setDeviceId();
        Logger().info('[FCM] ✅ Device ID saved (FCM disabled)');
      } catch (deviceIdError) {
        Logger().error('[FCM] ❌ Failed to save Device ID: $deviceIdError');
      }

      Logger().info('════════════════════════════════════════════════');
      Logger().info('❌ FCM Initialization FAILED (App continues)');
      Logger().info('════════════════════════════════════════════════');
      Logger().info('');
    }
  }
}

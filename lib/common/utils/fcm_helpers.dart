import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';

class FCMHelpers {
  Future<void> checkPermissions() async {
    // PermissionStatus status = await Permission.notification.request();

    // if (status != PermissionStatus.granted) {
    //   print('notification not allow');
    // }

    final settings = await FirebaseMessaging.instance.requestPermission();

    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      // still didnot give access? just skip other parts. This user will not get notification anyway
      Logger().info('no access permission!');
    }
  }

  // TODO:: SHOW MESSAGE
  Future<void> readInitMessage() async {
    // Get any messages which caused the application to open from
    // a terminated state.
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    // If the message also contains a data property with a "type" of "chat",
    // navigate to a chat screen
    if (initialMessage != null) {
      Logger()
          .info(initialMessage.notification!.title, title: 'read init message');
    }
  }

  Future<bool> checkSupported() {
    return FirebaseMessaging.instance.isSupported();
  }

  Future<void> getToken() async {
    String? token;
    await FirebaseMessaging.instance.getToken().then((e) {
      Logger().info(e, title: 'fcm token credentials');
      token = e;
    });
    await setToken(token);
  }

  Future<void> setToken(String? token) async {
    if (token is! String) Logger().error('FCM token invalid');

    StorageController().setFcmCredentials(token!);

    // Logger().info(token, title: 'set fcm token');

    // if (StorageController().getBranch() == null ||
    //     StorageController().getToken() == null) return;

    // await GraphQLPlainHelper().run(
    //   AuthQuery.fcmTokenCreate,
    //   isMutate: true,
    //   variables: {
    //     "deviceId": StorageController().getDeviceId(),
    //     "token": token,
    //     "deviceInfo": await DeviceInfo.deviceName(),
    //   },
    // );
  }

  // TODO:: SAVE TOKEN TO LOCALSTORAGE
  // TODO:: SAVE TOKEN TO DB
  // TODO:: MAKE ERROR MESSAGE
  void listenToken() async {
    try {
      FirebaseMessaging.instance.onTokenRefresh.listen((token) {
        Logger().error(token, title: 'check token');
        setToken(token);
      });
    } catch (e, trace) {
      await Sentry.captureException(
        e,
        stackTrace: trace,
      );
      Logger().error(e.toString(), title: 'fcm errors');
    }
  }

  // TODO:: SHOW MESSAGE
  void listenMessage() {
    // handle any interaction when the app is in the background via a
    // Stream listener
    // FirebaseMessaging.onMessageOpenedApp.listen(
    //   (RemoteMessage message) async {
    //     redirectToTransations(message.data);
    //   },
    // );

    // FirebaseMessaging.onBackgroundMessage((message) async {
    //   await Future.delayed(const Duration(milliseconds: 500));
    //   redirectToTransations(message.data);
    // });

    FirebaseMessaging.onMessage.listen((message) async {
      try {
        Logger().info(message.data, title: 'params data');
        if ([
          'id',
          'key',
          'title',
          'body',
        ]
            .where((key) => message.data.keys.where((e) => e == key).isEmpty)
            .isNotEmpty) {
          throw 'some params missing';
        }
        ToastHelpers().run(
          ToastMessageModel(
              message: message.data['body'],
              title: message.data['title'],
              typeMsg: getTypeToast(message.data['type'] ?? 'INFO'),
              imgUrl: message.data['photoUrl'],
              ms: 50000,
              onTap: () => redirectToTransations(message.data)),
        );
      } catch (e, trace) {
        await Sentry.captureException(
          e,
          stackTrace: trace,
        );
        Logger().error(e, title: 'fcm notif error');
      }
    });
  }

  void redirectToTransations(Map<String, dynamic> message) {
    final Map<String, String> params = message.keys.fold(
        {},
        (prev, key) => {
              ...prev,
              ...(['type', 'body', 'title', 'photoUrl']
                      .where((element) => element == key)
                      .isEmpty
                  ? {key: message[key].toString()}
                  : {})
            });

    Get.toNamed(RouteKeys().rFcm, parameters: params);
  }

  ToastMessageType getTypeToast(String type) {
    if (["INFO", "SUCCESS", "DANGER"].where((key) => key == type).isEmpty) {
      throw 'type not found on [getTypeToast]';
    }

    final Map<String, ToastMessageType> refs = {
      'INFO': ToastMessageType.fcmInfo,
      'SUCCESS': ToastMessageType.fcmSuccess,
      'DANGER': ToastMessageType.fcmError
    };

    return refs[type]!;
  }
}

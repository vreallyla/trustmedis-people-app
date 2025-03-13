import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:trustmedis_careezy/common/constants/config.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/controllers/validate_controller.dart';
import 'package:trustmedis_careezy/common/utils/fcm_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen_controller.dart';
import 'package:trustmedis_careezy/routes/screen_routes.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:get_storage/get_storage.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'firebase_options.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.

  Logger().info("Handling a background message: ${message.messageId}",
      title: 'firebase');

  // FCMHelpers().redirectToTransations(message.data);
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler2(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.

  Logger().info("Handling a background message 2: ${message.messageId}",
      title: 'firebase 2');

  FCMHelpers().redirectToTransations(message.data);
}

void main() async {
  // handdle issue notifications
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp({option});
  // Set the background messaging handler early on, as a named top-level function
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // init: localstorage
  await GetStorage.init();

  // Inisialisasi data zona waktu
  tz.initializeTimeZones();

  // init: device id at first launched
  StorageController().setDeviceId();

  // await getInfo();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FCMHelpers().checkPermissions();
  if (Platform.isAndroid) {
    await FirebaseMessaging.instance.setAutoInitEnabled(true);
  }

  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // FirebaseMessaging.onMessageOpenedApp
  //     .listen(_firebaseMessagingBackgroundHandler2);
  await SentryFlutter.init(
    (options) {
      options.dsn =
          'https://e15f7c5e074e8d52696c39371aaae004@o142167.ingest.us.sentry.io/4507880805236736';
      // Set tracesSampleRate to 1.0 to capture 100% of transactions for tracing.
      // We recommend adjusting this value in production.
      options.tracesSampleRate = 0.1;
      // The sampling rate for profiling is relative to tracesSampleRate
      // Setting to 1.0 will profile 100% of sampled transactions:
      options.profilesSampleRate = 0.1;
    },
    appRunner: () {
      // Initialize the locale data
      initializeDateFormatting('id_ID', null).then((_) {
        runApp(const MyApp());
      });
    },
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final authC = Get.put(AuthCredentialController());

  Future<void> checkForUpdate() async {
    try {
      AppUpdateInfo info = await InAppUpdate.checkForUpdate();
      Logger().info(info, title: 'Update Info');
    } on PlatformException catch (e, trace) {
      if (e.code == 'TASK_FAILURE' &&
          e.message?.contains('ERROR_APP_NOT_OWNED') == true) {
        Logger().error(
            'The app is not owned by any user on this device. Please ensure the app is installed from the Play Store.',
            title: 'Update Error');
      } else {
        Logger().error(e, title: 'Update Error');
      }
      if (!Config.isDev) {
        await Sentry.captureException(
          {'type': 'check playstore errors', 'details': e},
          stackTrace: trace,
        );
      }
    } catch (e, trace) {
      Logger().error(e, title: 'Unexpected Error');
      if (!Config.isDev) {
        await Sentry.captureException(
          {'type': 'check playstore errors', 'details': e},
          stackTrace: trace,
        );
      }
    }
  }

  void update() async {
    await InAppUpdate.startFlexibleUpdate();
    InAppUpdate.completeFlexibleUpdate()
        .then((_) {})
        .catchError((e, trace) async {
      await Sentry.captureException(
        {'type': 'update playstore errors', 'details': e},
        stackTrace: trace,
      );
    });
  }

  @override
  initState() {
    super.initState();
    checkForUpdate();
    test();
  }

  test() async {
    authC.vars.value.isOpenNotifFromBg = false;

    // Get any messages which caused the application to open from
    // a terminated state.
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    // If the message also contains a data property with a "type" of "chat",
    // navigate to a chat screen
    if (initialMessage != null) {
      authC.vars.value.isOpenNotifFromBg = true;
      Logger().error(initialMessage.data, title: 'terminated run');
      FCMHelpers().redirectToTransations(initialMessage.data);
    }
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessageOpenedApp
        .listen(_firebaseMessagingBackgroundHandler2);

    FCMHelpers().listenMessage();
    FCMHelpers().listenToken();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // init global: state managemet

    final _ = [
      Get.put(LoadingController()),
      Get.put(DialogMessageConttroler()),
      Get.put(ValidateController()),
      Get.put(SplashScreenController()),
      Get.put(MainController()),
      Get.put(CardAttendanceController()),
    ];

    // final textTheme = Theme.of(context).textTheme;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // textTheme: GoogleFonts.poppinsTextTheme(textTheme).copyWith(
        //   bodyMedium: GoogleFonts.poppins(textStyle: textTheme.bodyMedium),
        //   bodySmall: GoogleFonts.poppins(textStyle: textTheme.bodySmall),
        //   bodyLarge: GoogleFonts.poppins(textStyle: textTheme.bodyLarge),
        // ),
        fontFamily: 'Avenir',
        colorScheme: ColorScheme.fromSeed(seedColor: MColors.greenIHC.l6),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: const Locale('id', 'ID'),
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('id', ''), // Indonesian
        Locale('id_ID', ''), // Indonesian
        Locale('id', 'ID'), // Tambahkan lokal yang didukung
      ],
      getPages: [...ScreenRoutes().init()],
    );
  }
}

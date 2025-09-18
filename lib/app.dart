import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:trustmedis_careezy/common/constants/config.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/controllers/validate_controller.dart';
import 'package:trustmedis_careezy/common/utils/fcm_helpers.dart';

import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';
import 'package:trustmedis_careezy/flavors.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen.dart';
import 'package:trustmedis_careezy/modules/splash_screen/splash_screen_controller.dart';
import 'package:trustmedis_careezy/routes/screen_routes.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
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
  }

  @Deprecated('archived for documentation')
  void initFcm() async {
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
    }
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

    FcmHelpers().onListener();

    // final textTheme = Theme.of(context).textTheme;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return GetMaterialApp(
      title: F.name,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // textTheme: GoogleFonts.poppinsTextTheme(textTheme).copyWith(
        //   bodyMedium: GoogleFonts.poppins(textStyle: textTheme.bodyMedium),
        //   bodySmall: GoogleFonts.poppins(textStyle: textTheme.bodySmall),
        //   bodyLarge: GoogleFonts.poppins(textStyle: textTheme.bodyLarge),
        // ),
        fontFamily: 'Avenir',
        colorScheme: ColorScheme.fromSeed(seedColor: MColors.secondary.l6),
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

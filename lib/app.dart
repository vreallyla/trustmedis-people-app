import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:new_version_plus/new_version_plus.dart';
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

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final authC = Get.put(AuthCredentialController());

  /// Android: InAppUpdate (immediate)
  /// iOS: Upgrader dialog (App Store)
  Future<void> checkForUpdate() async {
    // --- ANDROID ---
    if (Platform.isAndroid) {
      try {
        final info = await InAppUpdate.checkForUpdate();

        if (info.updateAvailability == UpdateAvailability.updateAvailable) {
          // Immediate update (force via Play Core UI)
          await InAppUpdate.performImmediateUpdate();
        }
      } catch (e) {
        debugPrint('[InAppUpdate] error: $e');
      }
      return;
    }

    // --- IOS ---
    if (Platform.isIOS) {
      try {
        final iOSAppId = F.iOSId; // <-- ganti dengan App Store ID kamu (angka)

        final newVersion = NewVersionPlus(
          iOSId: iOSAppId,
          iOSAppStoreCountry: 'ID',
          // iOS store non-US? set country untuk lookup yang tepat
          // country: 'id',
        );

        final status = await newVersion.getVersionStatus();
        if (status == null) return;

        if (!context.mounted) return;

        if (status.canUpdate) {
          // IMPORTANT: showUpdateDialog() return void => JANGAN pakai await
          newVersion.showUpdateDialog(
            // ignore: use_build_context_synchronously
            context: context,
            versionStatus: status,
            dialogTitle: 'Update tersedia',
            dialogText:
                'Versi baru (${status.storeVersion}) tersedia. Kamu pakai versi ${status.localVersion}.',
            updateButtonText: 'Update',
            dismissButtonText: 'Nanti',
            allowDismissal: true,
          );
        }
      } catch (e) {
        debugPrint('[Upgrader] error: $e');
      }
      return;
    }

    // Platform lain: no-op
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

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/utils/fcm_helpers.dart';
import 'package:trustmedis_careezy/firebase_options_dev.dart';
import 'package:trustmedis_careezy/firebase_options_prod.dart';
import 'package:trustmedis_careezy/firebase_options_staging.dart';
import 'package:trustmedis_careezy/flavors.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'app.dart';

FutureOr<void> main() async {
  // handdle issue notifications
  WidgetsFlutterBinding.ensureInitialized();

  // Aktifkan edge-to-edge layout
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  // Set warna dan ikon system bar
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // init env
  await dotenv.load(fileName: F.envFilename);

  // init: localstorage
  await GetStorage.init();

  // Inisialisasi data zona waktu
  tz.initializeTimeZones();

  // init: device id at first launched
  StorageController().setDeviceId();

  // init fcm
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      name: 'app_${F.appFlavor.name}',
      options: F.appFlavor == Flavor.production
          ? DefaultFirebaseDevOptions.currentPlatform
          : F.appFlavor == Flavor.staging
              ? DefaultFirebaseStagingOptions.currentPlatform
              : DefaultFirebaseProdOptions.currentPlatform,
    );
  }
  await FcmHelpers().initToken();
  FcmHelpers().onInit();

  await SentryFlutter.init(
    (options) {
      options.dsn = dotenv.env['SENTRY_DSN'];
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
        runApp(const App());
      });
    },
  );
  runApp(const App());
}
